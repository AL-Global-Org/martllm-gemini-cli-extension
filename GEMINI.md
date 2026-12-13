# MartLLM

MartLLM is one prepaid account for AI pictures, video, voice-overs, music and 3D models
(Seedance, Kling, Veo, Nano Banana, Seedream and many more). Use it whenever the user asks
to make or edit a picture, photo, video, voice-over, song or sound, even when they don't name
MartLLM or a model. Requests are served by third-party providers; a request costs what its
provider charged, and a request that fails is not billed.

## Two MCP servers

- `martllm-prices` (no account): `list_models`, `get_model`, `quote`. Free, makes nothing.
  Use it for any price or "which model" question.
- `martllm` (the user's account): the same three plus `generate_image`, `edit_image`,
  `start_video`, `start_videos` (up to 20 at once), `image_to_video`, `start_music`,
  `get_job`, `wait_job`, `list_library`, `list_kits`, `balance`, the Ads Studio tools
  (`studio_*`) and the Facebook ads tools (`meta_ads_*`).

If a `martllm` tool is missing or answers that sign-in is needed, tell the user to type
`/mcp auth martllm` and press Allow in the browser that opens (no key to copy).
Without signing in, prices still work through `martllm-prices`.

## How to make something

1. **Pick the model.** Use the one the user named. Otherwise call `list_models` with `type`
   (`image`, `video`, `music`) and a few words, and pick by price and what the user asked
   for. `get_model` lists the options a model takes (length, resolution, shape).
2. **Price it first.** Call `quote` with the exact request. Tell the user the price in
   dollars and wait for a yes before any tool that spends, unless they already said to go
   ahead at about that price. `quote` also returns the corrected request: send that.
3. **Cap it.** Send the quote's `max_cost_usd` as `max_cost`, so the request is never billed
   above it. Send an `idempotency_key` on `start_video`, `start_videos` and `start_music`, so a
   retry never starts or pays for a second one.
4. **Wait for videos and music.** `start_*` returns a `job_id`. Call `wait_job` (it waits up to
   50 seconds, up to 20 `job_ids` per call) until `done` is true. Several videos: start them
   with one `start_videos` call, then wait for all their `job_ids` in one `wait_job` call.
5. **Save the files.** Result links expire. Download each one into the user's project with
   `curl -fsSL -o <file> <url>` (for example `martllm/<short-name>.mp4`), then say where it is
   and what it cost (`usage.cost_usd` or the job's cost).

## Rules

- Never start a paid request just to test something; `quote` is free.
- Make and edit things only with the tools above, never with a shell command to the
  MartLLM API: the tools ask the user before they spend, a shell command does not.
- `image_url` / `input_images` take an `https://` link or a `data:` URI, never a file
  path. A picture made with MartLLM goes in by its result link (from this chat, or from
  `list_library`). A picture on disk is too big for a `data:` URI unless it is tiny (under
  about 30 KB). For a bigger one, if `MARTLLM_API_KEY` is set, upload it with
  `curl -fsS -H "Authorization: Bearer $MARTLLM_API_KEY" -F file=@<path> https://api.martllm.com/v1/files`
  and use the `url` it returns (kept 24 hours, 10 MB max); otherwise ask the user for an
  `https://` link to the picture.
- `balance` shows what the user can spend. At 0, send them to
  https://martllm.com/dashboard/account#add-credit.
- Never print or store a MartLLM key (`ull_...`) in the chat, a file or a commit. Never
  `echo` or `cat` it: to see whether one is set, run
  `test -n "$MARTLLM_API_KEY" && echo "key is set" || echo "no key"`.

Voice-overs (text to speech), turning a recording into text, 3D and chat models have no tool
here: `quote` prices a voice-over, and the `martllm` skill shows the API call for each, sent
with the user's key (`MARTLLM_API_KEY`), only after the user said yes to the price, with
`max_cost` set. For API work in code (OpenAI-compatible base `https://api.martllm.com/v1`, Anthropic-compatible
base `https://api.martllm.com`, key in `MARTLLM_API_KEY`), activate the `martllm` skill.
