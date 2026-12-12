# simple-paper

A reusable Codex skill for reading AI/ML and other research papers: intuition, math, methodology, architecture, training, experiments, critique, and reproducibility.

## Install (macOS / Linux)

From this repository:

```bash
bash install.sh
```

This installs the skill for your user at `~/.agents/skills/simple-paper/SKILL.md`. Start a new Codex session after installing. No Python packages, API keys, or extra dependencies are required for the installer. Paper retrieval depends on your agent's available tools and network access.

For one project only, run the following from your target project's directory:

```bash
bash /path/to/simple-paper/install.sh --project
```

## Use in Codex

```text
$simple-paper https://arxiv.org/pdf/2312.02355
```

```text
$simple-paper ./papers/paper.pdf
Focus on the training algorithm, architecture, and suspected failures.
```

```text
$simple-paper https://arxiv.org/pdf/2312.02355
Save a self-contained Markdown summary for Notion.
```

## Update or remove

After pulling new changes (if you have configured a remote), reinstall with `bash install.sh --force`. For a project-scoped install use `--project --force` from that project.

To uninstall the user-scoped skill:

```bash
rm "$HOME/.agents/skills/simple-paper/SKILL.md"
rmdir "$HOME/.agents/skills/simple-paper"  # succeeds only if empty
```

## Files

- `skills/simple-paper/SKILL.md` — skill instructions.
- `install.sh` — safe, repeatable installer; refuses to replace modified skill files unless explicitly requested.

Codex installation reference: https://developers.openai.com/api/reference/cli
