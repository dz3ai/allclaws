# 新范式深度研究（Q4-8）— P4：Realtime Voice Agent

**Report date:** 2026-12-26 · **ROADMAP 项:** Q4-8 · **种子:** `docs/reports/weekly/2026-09-08-submodule-weekly.md` §五（AgentScope realtime voice）
**裁决:** **Emerging**（扩张中） · **成熟度:** **L2 — Emerging**

**[English](emerging-paradigms-realtime-voice.md)** | 中文

> "Realtime voice agent（DashScope + 本地传输）" — 2026-09-08 周报；2026-12-25 digest："Realtime voice/video keeps expanding"

## 定义

**流式语音到语音的会话**：音频帧经 transport 进出，VAD 判话轮，支持 barge-in 打断，tool call 在语音会话内执行——而不是 STT→LLM→TTS 的批处理管道。

## 实现（代码级）

### AgentScope — `agentscope.realtime` 包 + `RealtimeAgent`

代码：`agentscope` @ `976e2ff`（2026-10-15 钉选）· `src/agentscope/realtime/`、`src/agentscope/agent/_realtime/_agent.py`

- 四个 provider 后端，全部继承 `RealtimeModelBase`：`DashScopeRealtimeModel` + `DashScopeAudioRealtimeModel`（`_dashscope/`）、`GeminiRealtimeModel`（`_gemini/`）、`OpenAIRealtimeModel`（`_openai/`）、`XAIRealtimeModel`（`_xai/`）。
- DashScope 模型卡片（YAML）：`qwen-omni-turbo-realtime`、`qwen3-omni-flash-realtime`、`qwen3.5-omni-flash/plus-realtime`、`qwen3.8-omni-flash-realtime`；audio 模型 `qwen-audio-3.0/3.1-realtime-flash/plus`。
- 事件词表（`_events.py`）：`SpeechStartedEvent`、`SpeechEndedEvent`、`AudioDeltaEvent`、`TranscriptDeltaEvent`、`InputTranscriptionEvent`、`ToolCallEvent`、`ResponseCreatedEvent`、`ResponseDoneEvent`、`ModelErrorEvent`、`SessionEndedEvent`……——转写是一等数据流。
- `RealtimeAgent`（`agent/_realtime/_agent.py`）：话轮状态机——barge-in（`_barge_in`、`_barge_lock`）、带权限确认的 tool call（`push_tool_result`）、逐 turn 延迟指标；`PlayoutPosition`/`_playout.py` 支持 barge-in 时截断播放；`VADBase`/`SpeechTransition`（`_vad.py`）；`LocalAudioTransport` + `TransportBase`（`_transport/_local.py`）。
- README（`examples/realtime/README.md`）："The agent owns the model session, you own the transport, and one `agent.reply_stream(transport)` borrows both until the transport ends… The audio itself never reaches the view; the transport plays it." Extras：`agentscope[realtime,realtime-local,tui]`；demo 是 `local_mic.py`。
- 2026-09-15 digest（稳定性周）：重连前先发文本输入；重连时丢弃上一 session 的 terminal events；caller-committed turn 后请求 response；tool call 参数进事件流。

### OpenClaw — voice-call + Talk（最大的实时语音面）

代码：`openclaw` `origin/main` @ 2026-12-25 · 12-01 / 12-25 窗口 digest · 2026-09-01 以来 325 个 commit 主题命中 "voice"、72 个命中 "realtime"

- `voice-call` 家族：Twilio/Telnyx 尊重配置的响铃超时（#232320）、出站调用的非 owner 限制保留（#232414）、`feat(voice-call): reuse a dedicated session for inbound realtime consults (#229278)`。
- **Talk** 流：GPT-Live-1.2 摄像头输入走 WebRTC（#229693）；Gemini Live Duplex 1 caller-first 音频（#228691）；Gemini Duplex 在浏览器通话中看摄像头（#228777）；Gemini Decision 2 评估音频/视频/PDF（#228684）；"keep meeting voice connected after a GPT-Live session expires (#212659)"；"send each subagent answer to GPT-Live when checks finish separately (#230111)"；iOS 在 realtime Talk 中共享摄像头（#229707）。
- 2026-12-01 digest：原生 iOS 的"Talk in the composer card with a language choice"——语音成为 app 壳层的一等通道。

### ZeroClaw — 频道里的语音消息与 TTS

代码：`zeroclaw` `origin/master` @ 2026-12-25 · `crates/zeroclaw-api/src/tts.rs`、`crates/zeroclaw-channels/src/speech_segment.rs`、`crates/zeroclaw-channels/src/matrix.rs`

- 2026-09-15 digest：Matrix 语音回复以 **MSC3245 voice notes** 交付；`per_user_session` 支持群聊共享会话。
- 2026-12-25 digest：WhatsApp-web 下载入站文档并转写音频/视频媒体；"record unaddressed voice as passive context in listened groups (#12201)"。
- `speech_segment.rs` — 频道音频的语音分段。

### NanoBot — WebUI 的语音输入

- 2026-12-25 digest："Stop held voice recordings on release after going offline (#7593)"；WhatsApp/WeCom/Feishu/QQ 频道的语音处理（`nanobot/channels/*/runtime.py`）。

## 流式语音遇上 session/memory 时，什么先坏（研究问题 4）

1. **重连 vs 会话身份。** AgentScope 09-15 的修复就是这道缝：重连前先发文本；重连时丢弃上一 session 的 terminal events；caller-committed turn 之后再请求 response。语音会话不像文本会话那样可恢复——模型侧 session id 必须重建，旧事件要隔离。
2. **provider 语音会话过期 vs harness 会话寿命。** OpenClaw："keep meeting voice connected after a GPT-Live session expires (#212659)"——语音 provider 的会话会过期，而 agent 会话还在；harness 必须在不丢对话的前提下重新绑定。
3. **持久化边界只到 transcript。** AgentScope："The audio itself never reaches the view; the transport plays it。" 进 session log / memory 的是转写 + 工具事件，不是音频状态——memory（P2）无法还原"这句是被说出来的还是被 barge-in 打断的"。
4. **专用语音会话与复用。** OpenClaw 为入站实时咨询复用专用 session（#229278）——为一个流建的会话，之后当普通会话用。会话所有权（P1）必须容忍流的寿命。
5. **无人应答的语音变成被动上下文**（ZeroClaw #12201）——活跃流上下文与持久记忆的边界必须显式画出来。
6. **跨范式接线：** OpenClaw 把 subagent 答案送进 GPT-Live（#230111）——subagent 可观测性（P3）喂给实时语音流。

## 成熟度：L2 — Emerging

- 只有 AgentScope 交付了框架原生的 realtime 包（多 provider）；OpenClaw 有最深的消费级语音面（voice-call + Talk）；ZeroClaw/NanoBot 覆盖频道语音消息/转写。
- 语音没有共享协议或会话 schema；重连/过期语义各家自己定义。
- 仍在扩张（OpenClaw 15 周连续增长），所以是 **durable-emerging**：不是噪声，也尚未固化。

## 开放问题

- 语音转写会作为一等 entry 进 DAG session log（P1）吗，还是留在独立流？
- "barge-in" 在 session/memory 模型里有表示吗？
- DashScope/Gemini/OpenAI realtime provider 会收敛出共同事件 schema 吗（AgentScope 的 `_events.py` 是第一个候选）？
