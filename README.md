# fusion-skills

Claude Code skills for working on the fusion platform. Each skill is a folder under `skills/`
with a `SKILL.md` and optional `references/`.

## Install

```bash
make install     # link every skill into ~/.claude/skills/<name> (user level)
make list        # show the skills and which are installed
make uninstall   # remove the links again
```

The installed skill is a link to this repo, so `git pull` updates it at once. `make install`
never overwrites a real directory of the same name in `~/.claude/skills/`.

## Skills

| Skill | Use it for |
|---|---|
| [fusion-okf](skills/fusion-okf/SKILL.md) | Reading, extending and planning with the fusion-okf knowledge bundle - 1.0 knowledge, 2.0 (Citadel) knowledge and planning |

## License

GPL-3.0 - see [LICENSE](LICENSE).
