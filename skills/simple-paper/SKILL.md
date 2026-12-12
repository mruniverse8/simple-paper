---
name: simple-paper
description: Read, explain, and critically analyze research papers from URLs, arXiv IDs, PDFs, or local files. Use for paper walkthroughs, mathematical intuition, model architecture, training details, experiment analysis, reproducibility, and illustrated Markdown research notes with locally extracted paper figures.
---

# Simple Paper

Explain the supplied research paper so a technically minded reader can understand, critique, and implement its ideas. Start intuitively and build toward technical depth. Adapt length to the paper and the user's requested focus.

## Read and verify

- Obtain the full paper when possible, including appendices, figures, tables, and supplementary material. Inspect visuals when they matter. If only the abstract or a partial copy is accessible, disclose that limitation and do not imply full coverage.
- For implementation details, consult the official code, configurations, or supplementary materials when available. Identify the source and version if known; distinguish paper settings from repository defaults.
- Cite the paper by section, equation, figure, table, or page; link external sources. Mark missing details **Not reported in sources inspected**. Never invent settings or claim to have run experiments that were not run.

## Output structure

### 1. Abstract explained
Explain in plain language the problem, motivation, proposed solution, main findings, and why they matter. Give a one-sentence takeaway.

### 2. Research question and hypothesis
Identify the research question, explicit or inferred hypothesis, assumptions, and what evidence would support or falsify the hypothesis. Label inferred hypotheses.

### 3. Background and novelty
Explain prerequisite concepts and notation. Contrast the method with relevant prior approaches; distinguish genuine new contributions from reused components.

### 4. Methodology, architecture, and training
Walk through the actual method step by step, from inputs through outputs. Explain architecture, tensor shapes when known, key equations and mathematical intuition. Describe datasets, preprocessing, objectives, loss/reward functions, optimization, and training stages. Include relevant hyperparameters in the explanation, not just the final table. Use pseudocode or a small worked example when it improves understanding. Distinguish training from inference.

### 5. Experiments and results
Describe benchmarks, baselines, metrics, evaluation protocols, and key results with units and relevant comparison values. Explain important figures, tables, and ablations. Assess whether the evidence supports the hypothesis and whether comparisons are fair; note uncertainty and missing controls.

### 6. Conclusions
Summarize the contributions, practical implications, and what the results do and do not establish.

### 7. Critical analysis and suspected failures
Separate documented limitations from your own suspected failure modes. Discuss weaknesses, assumptions, bias, generalization, potential shortcuts, and missing experiments. Propose concrete tests, controls, and measurable outcomes to investigate important suspected failures.

### 8. Future work
Distinguish author-proposed directions from your own suggestions. Identify plausible improvements, alternative approaches, and useful follow-up experiments.

### 9. Reproducibility and implementation summary
Finish with a compact technical reference. Include, where applicable:

- Architecture, backbone, parameter count, inputs, outputs, and initialization.
- Datasets, splits, preprocessing, and evaluation protocol.
- Optimizer, learning rate, scheduler, batch size (global vs. per-device), steps/epochs, precision, and gradient accumulation.
- Losses, rewards, coefficients, and method-specific settings (e.g., RL rollout length, discount factor, clipping, KL, sampling temperature, or group size).
- Hardware, compute, seeds, inference settings, and official code/configuration links.
- A practical implementation sequence and unresolved reproduction blockers.

Use a table for settings when helpful. Trace values to their source and mark discrepancies or missing information. For non-ML papers, adapt or omit inapplicable training fields rather than forcing them.

## Save each review with original figures

Unless the user requests chat-only output, save every paper review as a Markdown file in its own folder, using the user's destination if specified or `papers/<paper-title-slug>/` relative to the current working directory. For multiple papers, create separate folders. Use a short, filesystem-safe title; add the arXiv ID or another stable identifier if names collide. Do not overwrite unrelated reviews.

```text
papers/<paper-title-slug>/
  review.md
  pictures/
    figure-01-architecture.png
    figure-02-method.png
    figure-03-results.png
```

- Create `pictures/` even if no figures are available. Save relevant original figures, architecture diagrams, plots, qualitative examples, and visual ablations from the paper, including useful appendix figures. Prioritize all substantive figures needed to explain the review; avoid logos, decorative images, and duplicate panels. Include important tables as Markdown when practical, or image crops if their visual layout is essential.
- Inspect the original PDF pages visually. Use an available PDF renderer or image extraction tool (for example, PyMuPDF, Poppler, or equivalent). For vector plots, multi-panel figures, or diagrams assembled from multiple elements, render and crop the complete figure from its page at a readable resolution (approximately 200–300 DPI); do not rely only on embedded raster-image extraction. Prefer PNG for diagrams and plots, preserving labels, legends, and axes. Never substitute generated or invented images for original figures.
- Name images using their original figure number and a descriptive slug, such as `figure-02-training-pipeline.png` or `figure-a03-ablation.png`. Preserve panel labels; identify any crops, and retain enough context for accurate interpretation. Avoid overwriting different images with the same filename.
- Embed figures beside the relevant explanation in `review.md` using standard relative Markdown links, for example `![Figure 2 — Training pipeline](pictures/figure-02-training-pipeline.png)`. Follow each image with a concise explanation, original figure number, PDF page, and source URL. Paraphrase captions when appropriate and respect the paper's license and applicable reproduction rights. For figures that cannot be reproduced, link to the original and explain them instead.
- Verify that all referenced local image paths exist, that files open and show the intended figures, and that no temporary files or broken links remain. If the PDF or figure extraction tools are unavailable, still produce the review and `pictures/` folder where filesystem access permits; explicitly report which figures could not be saved and why. Never claim extraction succeeded unless verified.
- Return the review path, pictures folder path, and a brief summary of saved figures and limitations. For Notion, keep the Markdown and `pictures/` together; import behavior may require separately uploading images. If file creation is unavailable, explain the limitation and provide the review in chat instead.

## Presentation rules

- Use clear headings, precise explanations, and readable math; define notation before using it.
- Distinguish author claims, observed evidence, and your own interpretations. Do not overstate causality or novelty.
- Prioritize understanding and reproducibility over a generic summary.
- Produce a self-contained Markdown review with source links, equations, tables, embedded local figures, and no conversational filler; follow the output-folder convention above.
- If no paper or identifier is supplied, ask for it rather than inventing a paper.
