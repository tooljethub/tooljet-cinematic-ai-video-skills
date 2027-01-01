# Install — Cinematic AI Video Skills

## One command (local copy)
```bash
./install.sh [target-dir]
```
Default target: `./tooljet-cinematic-skills`. It copies `skills/` (30 files), `agents/` (6), `catalogue/` (509 entries), `templates/`, `docs/`, `assets/`, README and this file. **Honest scope:** local file copy only — no network, no account, no automatic registration inside any AI platform.

## Use with your AI
- **Muse / Claude-style skills:** point your skills directory at the installed `skills/` folder, or paste one skill file into chat.
- **ChatGPT / Gemini / other AI:** paste the chosen skill file, then add your inputs.
- **Agents:** paste an `agents/` role file first, then the skills it lists.
- **No install:** read a skill as a checklist and do it manually.

## Verify
```bash
ls tooljet-cinematic-skills/skills | wc -l     # 30
grep -c '^| H-' tooljet-cinematic-skills/catalogue/batch-*.md   # 100 100 100 100 109
```
