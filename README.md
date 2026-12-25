<p align="center"><img src="assets/logo.png" alt="MartLLM" width="96" height="96"></p>

# MartLLM for Gemini CLI

```bash
gemini extensions install https://github.com/AL-Global-Org/martllm-gemini-cli-extension --consent
```

Then start `gemini` and ask: "make a 5-second video of a cat surfing at sunset".
The first time, choose Yes, then press **Allow** in the browser that opens.

<details>
<summary>More</summary>

Make pictures, videos and music from Gemini CLI with one prepaid MartLLM account, and see what any
model costs before you spend. Seedance, Kling, Veo, Nano Banana, Seedream and the other models on
[martllm.com/models](https://martllm.com/models?ref=github:martllm-gemini-cli-extension).

### Before you start

- Gemini CLI 0.32.0 or later (`gemini --version`). Update with `npm install -g @google/gemini-cli@latest`
  or `brew upgrade gemini-cli`. Before 0.32.0 the extension's safety rules are skipped, so in YOLO mode
  the tools that spend from your balance would run without asking; before 0.21.0 the MCP servers do not
  connect at all.
- Gemini CLI needs its own model access: a Gemini API key from Google AI Studio, or Google Cloud.
  With a personal Google account, Gemini CLI's own sign-in may answer that it is no longer supported
  and point to Antigravity; a Gemini API key works.

### Sign-in

The first time you start `gemini`, it asks once to open MartLLM in your browser. Choose Yes, then press
Allow (sign in to MartLLM first if you are not). No key to copy. Prices work without signing in.
If you said No, type `/mcp auth martllm` later.

**Already have a MartLLM key on this computer?** If `MARTLLM_API_KEY` is set, the extension uses it
and skips the browser. A key saved by `npx martllm init` or martllm.com/SKILL.md is in
`~/.uberllm/key`; Gemini CLI cannot read a file for this, so add
`export MARTLLM_API_KEY="$(cat ~/.uberllm/key)"` to your shell profile to use it. Keys are at
[martllm.com/dashboard/keys](https://martllm.com/dashboard/keys?ref=github:martllm-gemini-cli-extension).

### What you get

| Part | What it does |
| --- | --- |
| MCP server `martllm` (`https://api.martllm.com/mcp/connect`) | Signed in: make and edit pictures (also from files on your computer), voice-overs, start videos (up to 20 at once) and music, wait for them, see your library, brand kits and balance. |
| MCP server `martllm-prices` (`https://api.martllm.com/mcp/public`) | No account: list models with their prices, read a model's options, price a request without making anything. |
| Commands | `/martllm:price`, `/martllm:models`, `/martllm:image`, `/martllm:video`, `/martllm:music`, `/martllm:balance`. |
| `GEMINI.md` | Tells Gemini to price a request first, cap it at that price, wait for the file and save it in your folder. |
| Skill `martllm` | The full MartLLM guide (https://martllm.com/SKILL.md) for using the API in your code. |
| Policy | The tools that spend from your balance ask you first, in YOLO mode too. |

Try:

```text
/martllm:price 8-second Veo 3.1 video, 1080p
/martllm:video 5-second Seedance 2.5 clip of a cat surfing at sunset, vertical
/martllm:image 4 product photos of my bottle on a beach
/martllm:models video kling
```

Or just ask: "Turn this picture into a 5-second video", "What would a 10-second Kling video cost?"

### Asking before spending

Gemini CLI asks before each MartLLM tool. For the free ones (prices, models, jobs, balance) you can
pick "Allow tool for this session". Picking "Allow all server tools for this session" also lets the
paid tools run without asking until you quit, so pick it only if you want that.

### Costs

MartLLM is prepaid. Each request costs the price of the offer that served it, and the price is shown before
anything is made; a request that fails is not billed. Adding credit by card costs 5.5% + $0.50.
Requests sent through MartLLM are served by third-party providers. Gemini CLI itself and your Gemini
plan are separate from MartLLM.

### Update and remove

```bash
gemini extensions update martllm
gemini extensions uninstall martllm
```

Gemini CLI is listed with what it spent on
[martllm.com/dashboard/apps](https://martllm.com/dashboard/apps?ref=github:martllm-gemini-cli-extension).
Set a monthly limit there, or disconnect it to sign Gemini CLI out of your account.

### Privacy, terms and support

- Privacy policy: https://martllm.com/privacy
- Terms: https://martllm.com/terms
- Support: contact@martllm.com, https://martllm.com/contact
- Guide: https://martllm.com/docs/gemini-cli

MartLLM is operated by MartLLM, Inc. This extension is MIT licensed.

</details>
