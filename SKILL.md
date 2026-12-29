---
name: ml-ppt
description: Make an editable PowerPoint deck on a machine learning or deep learning topic, from a short overview or reference documents. Use when the user types /ml-ppt or asks for a PPT, slides or lecture deck on an ML, DL, neural network or data science topic.
argument-hint: "[topic] [paths to reference docs] [purpose, level, slides, style]"
---

# ML/DL decks

Runs PPT Master in Guided Mode with defaults suited to ML/DL. The user wants to define the kind of deck before it is built, so never skip confirmation unless they say to.

## Steps

1. If no topic or reference document was given, ask for one and stop.
2. Find PPT Master: `PPT_ROOT` is `D:/projects/PPT` if `D:/projects/PPT/skills/ppt-master` exists, otherwise `ppt-master` in the user's home folder. If neither exists, tell the user to run `setup.ps1` from this skill's folder. Read `PPT_ROOT/skills/ppt-master/SKILL.md` and follow it, with that folder as `SKILL_DIR`, using absolute paths. On Windows use `python`, not `python3`.
3. Select **Guided Mode**. Create the project under `PPT_ROOT/projects/`.
4. Let its confirmation steps settle the brief. Carry over everything the user already said and do not ask it again. Also settle purpose (class, seminar, revision) and level (beginner, undergraduate, advanced). Suggest the defaults below as suggestions, not locked choices.
5. Build and verify. When `quick-verify` reports `skipped_no_libreoffice`, render the draft with PowerPoint into a new empty folder: `powershell -NoProfile -ExecutionPolicy Bypass -File <this skill's folder>/preview.ps1 -Pptx <draft.pptx> -OutDir <folder>`. Look at every slide, fix overflow, overlaps and broken equations, then verify and render again.
6. Publish. Give the user the full path of the `.pptx`.

## Suggested defaults

- One topic per deck, about 15 slides, 16:9, clean and light, with speaker notes.
- Flow: problem and real example, intuition, maths, worked example, algorithm or architecture, code, results, pros/cons and common mistakes, recap and quiz. Drop what does not fit the topic.

## ML/DL content rules

- Equations are native editable Office Math. Define every symbol and keep notation the same across slides.
- Compute worked examples in Python and copy the numbers from the output.
- Plots come from code that was actually run (scikit-learn, PyTorch, matplotlib are installed). Never invent metrics or curves; name the dataset. Label an illustrative sketch as illustrative.
- Prefer native charts for simple data. Use images only for plots PowerPoint cannot chart, such as decision boundaries.
- Draw architectures as editable shapes, with tensor shapes checked against the layer arithmetic.
- Run every code snippet before it goes on a slide. Keep it to about 12 lines.
- With reference documents, take facts from them and cite the source and page in the notes. Say so when something comes from elsewhere.
