# Emerging Paradigms Deep-Dive (Q4-8) — P4: Realtime Voice Agents
**[中文](emerging-paradigms-realtime-voice.zh-CN.md)** | English

**Report date:** 2026-12-26 · **ROADMAP item:** Q4-8 · **Seed:** `docs/reports/weekly/2026-09-08-submodule-weekly.md` §五 (AgentScope realtime voice)
**Verdict:** **Emerging** (expanding quickly) · **Maturity:** **L2 — Emerging**

> "Realtime voice agent (DashScope + 本地传输)" — 2026-09-08 weekly digest; 2026-12-25 digest: "Realtime voice/video keeps expanding"

## Definition

A **streaming speech-to-speech session**: audio frames in/out over a transport, voice-activity detection, turn-taking with barge-in, and tool calls executed inside the live session — as opposed to batch STT→LLM→TTS pipelines.

## Implementations (code-level)

### AgentScope — `agentscope.realtime` package + `RealtimeAgent`

Code: `agentscope` @ `976e2ff` (2026-10-15 pin) · `src/agentscope/realtime/`, `src/agentscope/agent/_realtime/_agent.py`

- Four provider backends, all `RealtimeModelBase` subclasses: `DashScopeRealtimeModel` + `DashScopeAudioRealtimeModel` (`_dashscope/`), `GeminiRealtimeModel` (`_gemini/`), `OpenAIRealtimeModel` (`_openai/`), `XAIRealtimeModel` (`_xai/`).
- Model cards (YAML) for the DashScope models: `qwen-omni-turbo-realtime`, `qwen3-omni-flash-realtime`, `qwen3.5-omni-flash/plus-realtime`, `qwen3.8-omni-flash-realtime`; audio models `qwen-audio-3.0-3.1-realtime-flash/plus`.
- Event vocabulary (`_events.py`): `SpeechStartedEvent`, `SpeechEndedEvent`, `AudioDeltaEvent`, `TranscriptDeltaEvent`, `InputTranscriptionEvent`, `ToolCallEvent`, `ResponseCreatedEvent`, `ResponseDoneEvent`, `ModelErrorEvent`, `SessionEndedEvent`… — transcription is a first-class stream.
- `RealtimeAgent` (`agent/_realtime/_agent.py`): the turn-taking state machine — barge-in (`_barge_in`, `_barge_lock`), tool calls with permission prompts (`push_tool_result`), per-turn latency metrics; `PlayoutPosition`/`_playout.py` for truncating playback on barge-in; `VADBase`/`SpeechTransition` (`_vad.py`); `LocalAudioTransport` + `TransportBase` (`_transport/_local.py`).
- README (`examples/realtime/README.md`): "The agent owns the model session, you own the transport, and one `agent.reply_stream(transport)` borrows both until the transport ends… The audio itself never reaches the view; the transport plays it." Extras: `agentscope[realtime,realtime-local,tui]`; `local_mic.py` demo.
- 2026-09-15 digest (stability round): send text input before reconnect; drop the previous session's terminal events on reconnect; request response after a caller-committed turn; tool-call arguments into the event stream.

### OpenClaw — voice-call + Talk (the largest realtime surface)

Code: `openclaw` `origin/main` @ 2026-12-25 · digest evidence from 12-01 / 12-25 windows · 325 commit subjects match "voice" and 72 match "realtime" since 2026-09-01

- `voice-call` family: Twilio/Telnyx ring timeout honored (#232320), outbound-call non-owner restrictions preserved (#232414), `feat(voice-call): reuse a dedicated session for inbound realtime consults (#229278)`.
- **Talk** streams: GPT-Live-1.2 camera input over WebRTC (#229693); Gemini Live Duplex 1 caller-first audio (#228691); Gemini Duplex camera in browser calls (#228777); Gemini Decision 2 evaluating audio/video/PDFs (#228684); "keep meeting voice connected after a GPT-Live session expires (#212659)"; "send each subagent answer to GPT-Live when checks finish separately (#230111)"; iOS camera during realtime Talk (#229707).
- 2026-12-01 digest: native iOS "Talk in the composer card with a language choice" — voice as a first-class channel in the app shell.

### ZeroClaw — voice notes and TTS in channels

Code: `zeroclaw` `origin/master` @ 2026-12-25 · `crates/zeroclaw-api/src/tts.rs`, `crates/zeroclaw-channels/src/speech_segment.rs`, `crates/zeroclaw-channels/src/matrix.rs`

- 2026-09-15 digest: Matrix voice replies delivered as **MSC3245 voice notes**; `per_user_session` group-chat session switch.
- 2026-12-25 digest: WhatsApp-web downloads inbound documents and transcribes audio/video media; "record unaddressed voice as passive context in listened groups (#12201)".
- `speech_segment.rs` — speech segmentation for channel audio.

### NanoBot — voice input in the WebUI

- 2026-12-25 digest: "Stop held voice recordings on release after going offline (#7593)"; WhatsApp/WeCom/Feishu/QQ channel voice handling (`nanobot/channels/*/runtime.py`).

## What breaks when streaming voice meets session/memory (research question 4)

1. **Reconnect vs session identity.** AgentScope's 09-15 fixes are exactly the seam: before reconnecting, send text input; on reconnect, discard the previous session's terminal events; request a response after a caller-committed turn. A voice session is not resumable the way a text session is — the model-side session id must be re-established and stale events fenced.
2. **Provider voice-session expiry vs harness session lifetime.** OpenClaw: "keep meeting voice connected after a GPT-Live session expires (#212659)" — the voice provider session expires while the agent session persists; the harness must re-bind without losing the conversation.
3. **The persistence boundary is transcript-only.** AgentScope: "The audio itself never reaches the view; the transport plays it." What lands in the session log / memory is the transcript + tool events, not audio state — so memory (P2) cannot reconstruct delivery (was it spoken? interrupted? barged-in-over?).
4. **Dedicated voice sessions and reuse.** OpenClaw reuses a dedicated session for inbound realtime consults (#229278) — a session created for a stream, then reused as a normal session. Session ownership (P1) must tolerate a stream's lifetime.
5. **Unaddressed voice becomes passive context** (ZeroClaw #12201) — the boundary between live streaming context and durable memory has to be drawn explicitly.
6. **Cross-paradigm wiring:** OpenClaw routes subagent answers to GPT-Live (#230111) — subagent observability (P3) feeding a live voice stream.

## Maturity: L2 — Emerging

- Only AgentScope ships a framework-native realtime package with multiple providers; OpenClaw ships the deepest consumer-facing voice surface (voice-call + Talk); ZeroClaw/NanoBot cover channel voice notes / transcription.
- No shared protocol or session schema for voice; reconnect/expiry semantics are platform-specific.
- Still expanding (15 weeks of continuous growth at OpenClaw), so **durable-emerging**: not noise, not yet consolidated.

## Open questions

- Will voice transcripts enter the DAG session log as first-class entries (P1), or stay in a separate stream?
- Is "barge-in" representable in the session/memory model at all?
- Do DashScope/Gemini/OpenAI realtime providers converge on a common event schema (AgentScope's `_events.py` is the first candidate)?
