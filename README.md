# bluefrog-box — Phemro skills

Third-party Claude Code skills vetted against the Nimblewright / OpenMontage pipeline. Vendored copies, pinned to the upstream commit in `SOURCES.md`, so an upstream change can't silently alter the pipeline.

## Install (Air or mini)

```bash
git clone https://github.com/Phemro/bluefrog-box ~/projects/phemro/bluefrog-box
cd ~/projects/phemro/bluefrog-box && ./install.sh          # all skills
./install.sh relight                                       # just one
```

Skills are symlinked into `~/.claude/skills/`, so `git pull` updates them in place.

## Skills

| Skill | Use | Channels | Keys |
|---|---|---|---|
| `ffmpeg-skill` | Local FFmpeg engine: cut, captions, reframe, loudness, platform exports + checks | all (post / QC after OpenMontage) | none |
| `ghost-editor` | Raw talking-head take → finished vertical reel, 19 styles | UGC twin, Squirrel & Potato | `GEMINI_API_KEY` (free tier, B-roll QA) |
| `relight` | Relight + background swap on talking-head footage (Nano Banana Pro + Kling O1 via fal) | UGC twin | `FAL_KEY` in `~/.claude/fal.env` |
| `shorts` | Longform → shortform with segment scoring, Remotion captions | Squirrel & Potato | none |
| `motion-broll` | Talking-head + transcript → motion-graphic B-roll on the spoken word | UGC twin, Squirrel & Potato | none |
| `sound-effects` | Measured SFX/beat pass for HyperFrames/Remotion motion pieces | all motion work | none |

## Notes

- `relight` upstream has no license file — in-house use only; don't redistribute. Its sibling `mediagen` skill was left out (fal MCP already covers it).
- `shorts` uses Remotion. Fine on the solo free tier; route overlapping work to HyperFrames per the licensing plan.
- Evaluated and passed (see `SOURCES.md`): openai/whisper, MotionClone, CreatorOS-Studio, yt-dip, claude-viral-radar, iart-ai/motion-skills, mattypark/Motion-graphics-skill. Held: CloudAI-X/threejs-skills.
