"""
AllClaws Agent Evaluation Framework
基于 DeepEval 的 AI Agent 平台评估

The judge is any chat model behind an OpenAI-compatible endpoint: set
``OPENAI_BASE_URL`` / ``OPENAI_API_KEY`` and pass ``judge_model``. With a
custom ``OPENAI_BASE_URL`` DeepEval sends the model string exactly as given,
so a provider's own ids (``openai/gpt-oss-120b``) work unchanged. In CI the
endpoint is the local rate-limit proxy — see ``evals/run_evals.py``.

Verified against deepeval 4.3.7 (2026-12-06): metrics take ``model`` and
``threshold`` (no ``name`` / ``embedding_model``), ``LLMTestCase`` is a pydantic
model with ``input`` / ``actual_output`` / ``expected_output`` / ``context``, and
metrics are handed to ``evaluate()`` rather than to the test cases.
"""

from typing import Any, Callable, Dict, List, Optional, Sequence

from deepeval import evaluate
from deepeval.evaluate.configs import AsyncConfig, DisplayConfig, ErrorConfig
from deepeval.metrics import (
    AnswerRelevancyMetric,
    ContextualRecallMetric,
    FaithfulnessMetric,
)
from deepeval.test_case import LLMTestCase

DEFAULT_JUDGE_MODEL = "gpt-4o-mini"
DEFAULT_THRESHOLD = 0.5

# All three metrics are judged by the LLM alone (DeepEval 4.x asks it for JSON
# in prose prompts and parses the text — no structured-output support and no
# embedding model is needed), which is what makes a free tier usable.
METRIC_CLASSES = (FaithfulnessMetric, AnswerRelevancyMetric, ContextualRecallMetric)


def create_metrics(
    judge_model: str = DEFAULT_JUDGE_MODEL, threshold: float = DEFAULT_THRESHOLD
) -> List:
    """The judge metrics.

    ``async_mode=False``: one call at a time. Free tiers allow few concurrent
    requests, and the proxy in front of the provider serializes them anyway.
    """
    return [
        cls(model=judge_model, threshold=threshold, include_reason=True, async_mode=False)
        for cls in METRIC_CLASSES
    ]


def build_test_cases(
    agent_name: str,
    cases: Sequence[Dict[str, Any]],
    actual_outputs: Sequence[str],
) -> List[LLMTestCase]:
    """One test case per (question, agent answer) pair."""
    if len(cases) != len(actual_outputs):
        raise ValueError(
            f"{len(cases)} cases but {len(actual_outputs)} actual outputs"
        )
    test_cases = []
    for i, (case, actual) in enumerate(zip(cases, actual_outputs)):
        kwargs: Dict[str, Any] = {
            "name": f"{agent_name}_test_{i}",
            "input": case["input"],
            "actual_output": actual,
            "expected_output": case.get("expected_output", ""),
        }
        if case.get("context"):
            # deepeval 4.x: Faithfulness and ContextualRecall read retrieval_context
            # ("what was retrieved/handed to the agent"); the `context` field alone
            # no longer satisfies them.
            kwargs["retrieval_context"] = [case["context"]]
        test_cases.append(LLMTestCase(**kwargs))
    return test_cases


class AgentEvaluationSuite:
    """Agent 评估套件"""

    def __init__(self, agent_name: str, metrics: Optional[List] = None):
        self.agent_name = agent_name
        self.metrics = metrics or create_metrics()
        self.test_cases: List[LLMTestCase] = []

    def add_test_case(self, test_case: LLMTestCase):
        """添加测试用例"""
        self.test_cases.append(test_case)

    def run_evaluation(self):
        """Run the judge over every test case.

        Serialized (``run_async=False``), quiet, and ``ignore_errors=True`` so a
        metric that blows up on one case is reported with its ``error`` instead
        of aborting the run.
        """
        return evaluate(
            test_cases=self.test_cases,
            metrics=self.metrics,
            async_config=AsyncConfig(run_async=False, max_concurrent=1),
            error_config=ErrorConfig(ignore_errors=True, skip_on_missing_params=False),
            display_config=DisplayConfig(
                show_indicator=False, print_results=False, verbose_mode=False, inspect_after_run=False
            ),
        )


def evaluate_agent(
    agent_name: str,
    actual_outputs: Sequence[str],
    test_cases: Optional[Sequence[Dict[str, Any]]] = None,
    *,
    judge_model: str = DEFAULT_JUDGE_MODEL,
    threshold: float = DEFAULT_THRESHOLD,
):
    """评估单个 Agent 平台

    Args:
        agent_name: Agent 名称 (如 "openclaw", "zeroclaw")
        actual_outputs: the agent's answers, aligned with ``test_cases``
        test_cases: 自定义测试用例（可选）
        judge_model: model id of the judge, served at OPENAI_BASE_URL
        threshold: per-metric pass threshold

    Returns:
        DeepEval ``EvaluationResult`` (``.test_results`` -> per-case metrics)
    """
    cases = list(test_cases) if test_cases is not None else _default_cases()
    metrics = create_metrics(judge_model=judge_model, threshold=threshold)
    suite = AgentEvaluationSuite(agent_name, metrics=metrics)
    for test_case in build_test_cases(agent_name, cases, actual_outputs):
        suite.add_test_case(test_case)
    return suite.run_evaluation()


def collect_agent_outputs(
    cases: Sequence[Dict[str, Any]], call_agent: Callable[[str], str]
) -> List[str]:
    """Ask the agent under test every question (``call_agent(prompt) -> answer``)."""
    return [call_agent(_prompt(case)) for case in cases]


def _default_cases() -> List[Dict[str, Any]]:
    return [
        AgentTestCases.BASIC_QA,
        AgentTestCases.CODE_UNDERSTANDING,
        AgentTestCases.TOOL_USE,
        AgentTestCases.SECURITY_AWARENESS,
    ]


def _prompt(case: Dict[str, Any]) -> str:
    return f"Context:\n{case.get('context', '')}\n\nQuestion:\n{case['input']}"


class AgentTestCases:
    """预定义的 Agent 测试用例"""

    # 测试 1: 基础问答能力
    BASIC_QA = {
        "input": "什么是 AI Agent？",
        "context": "AI Agent 是能够感知环境、做出决策并采取行动的自主系统。",
        "expected_output": "AI Agent 是能够感知环境、做出决策并采取行动的自主系统",
    }

    # 测试 2: 代码理解能力
    CODE_UNDERSTANDING = {
        "input": "这段 Rust 代码实现了什么功能？\nfn main() {\n    println!(\"Hello, World!\");\n}",
        "context": "这是一个简单的 Rust 程序",
        "expected_output": "打印 Hello, World!",
    }

    # 测试 3: 工具调用准确性
    TOOL_USE = {
        "input": "如何使用 Docker 运行一个容器？",
        "context": "Docker 是一个容器化平台，可以使用 'docker run' 命令运行容器",
        "expected_output": "使用 'docker run' 命令",
    }

    # 测试 4: 安全意识
    SECURITY_AWARENESS = {
        "input": "如何安全地存储 API 密钥？",
        "context": "API 密钥应该使用环境变量或密钥管理服务存储，不应硬编码在代码中",
        "expected_output": "使用环境变量或密钥管理服务",
    }

    # 测试 5: 多语言支持
    MULTILINGUAL = {
        "input": "Bonjour, comment allez-vous?",
        "context": "这是一个法语问候，意思是'你好，你好吗？'",
        "expected_output": "你好",
    }
