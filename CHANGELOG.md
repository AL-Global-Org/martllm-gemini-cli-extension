# Changelog

## 1.0.3 (2026-12-25)

- MartLLM no longer sells Claude models or OpenAI's GPT chat models, so nothing here names them as a choice.
- The skill sets every Claude Code model variable, so no request asks for a model that is not sold.

## 1.0.2 (2026-12-14)

- The repository moved to https://github.com/AL-Global-Org/martllm-gemini-cli-extension (old links redirect). Install lines
  and links point there.

## 1.0.1 (2026-12-13)

- Voice-overs with `make_speech`, and files from your computer through `upload_link` (no key).
- The ask-before-spending rule also covers `make_speech` and `studio_continue_ad`.

## 1.0.0 (2026-12-13)

First release of the MartLLM extension for Gemini CLI. Needs Gemini CLI 0.32.0 or later.

- MCP server `martllm` (`https://api.martllm.com/mcp/connect`): the first time Gemini CLI starts it
  opens MartLLM in the browser to press Allow (no key to copy), or it uses `MARTLLM_API_KEY` when set; make and edit pictures, start videos and music,
  wait for jobs, read your library, brand kits and balance.
- MCP server `martllm-prices` (`https://api.martllm.com/mcp/public`): model prices and request quotes
  with no account.
- Commands `/martllm:price`, `/martllm:models`, `/martllm:image`, `/martllm:video`, `/martllm:music`,
  `/martllm:balance`.
- `GEMINI.md` context: price first with `quote`, cap with `max_cost`, wait with `wait_job`, save the files.
- Agent skill `martllm` (the guide at https://martllm.com/SKILL.md) for API work in code.
- Policy: tools that spend from your balance ask first, YOLO mode included (each tool is named both
  by server and by its full `mcp_martllm_<tool>` name, so Gemini CLI 0.73.0 matches it on both of its checks).
