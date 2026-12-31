---
name: html-slides
description: >-
  Generate 16:9 presentations from Markdown outlines or topic briefs as a
  self-contained HTML slide deck, and export borderless 16:9 PDF and native
  editable PPTX files. Use this skill whenever the user asks to create, update,
  or export HTML slides, convert a Markdown outline into a presentation, or build
  HTML/PDF/PPTX decks following the workspace slide template style.
---

# HTML Slides Workflow

Convert a user's Markdown outline (or brief) into a single-file, offline-portable
16:9 HTML presentation (`1280×720`), then export to borderless PDF and native
editable PowerPoint (`.pptx`).

## Skill Assets

- **Master HTML template (12 layouts + embedded logos)**:
  [slide-template.html](./resources/slide-template.html)
- **Pre-trimmed brand logos** (transparent padding removed):
  - Icon (`204×172`, 1.186:1): [brand_icon.png](./resources/brand_icon.png)
  - Wordmark (`555×141`, 3.936:1): [brand_wordmark.png](./resources/brand_wordmark.png)
- **One-command PDF + PPTX exporter (Windows)**:
  [export-slides.ps1](./scripts/export-slides.ps1)
- **Example Markdown outline**:
  [sample-outline.md](./examples/sample-outline.md)

## Supported Slide Layouts

Select the layout from [slide-template.html](./resources/slide-template.html)
that best fits each section of the user's Markdown (or match explicit tags like `[條列頁]`):

| Markdown Tag / Intent | Template Class / Slide | Best For |
| :--- | :--- | :--- |
| Cover (first slide) | `.cover-layout` (Slide 1) | Title, subtitle, department, presenter, date |
| `[議程]` / Agenda | `.agenda-layout` (Slide 2) | Left summary card + 4 numbered agenda items |
| `[章節頁]` / Section Break | `.section-divider-wrap` (Slide 3) | Major topic transition (`PART 01` + title) |
| `[條列頁]` / Classic Bullets | `.takeaway-bar` + `.classic-bullets` (Slide 4) | Top Key Takeaway + 2-level classic PPT bullets |
| `[左文右圖]` / Text + Visual | `.split-layout` + `.visual-frame` (Slide 5) | Left bullets/callout + right inline `<svg>` chart or image |
| `[大表格]` / Full Data Table | `.data-table.full-table` (Slide 6) | Full-width multi-column table + `.total-row` + footnote |
| `[2x3卡片]` / 2×3 Grid | `.grid-2x3` + `.card` (Slide 7) | 6-module framework or feature grid |
| `[KPI+雙欄]` / KPI + Compare | `.kpi-row` + `.two-col` (Slide 8) | 4 KPI cards + 2 comparison panels |
| `[時程+表格]` / Roadmap | `.roadmap-row` + `.data-table` (Slide 9) | 4-step horizontal milestones + compact matrix |
| `[甘特圖]` / Gantt Chart | `.gantt-grid` + `.gantt-bar` (Slide 10) | Multi-week project schedule (pure CSS Grid, editable in PPTX) |
| `[循序圖]` / Sequence Diagram | `.seq-canvas` + inline `<svg>` (Slide 11) | System/API interaction lifelines & async flows (offline SVG) |
| Closing (last slide) | `.closing-wrap` (Slide 12) | Thank You / Q&A + contact info |

## Strict Technical Rules

1. **Zero external dependencies**: Never load external CDNs, Google Fonts, or remote images. Keep all CSS, JS, inline `<svg>`, and Base64 logos inside the single `.html` file.
2. **Logo integrity (never hand-transcribe Base64)**:
   - Reuse the exact Base64 data URIs from [slide-template.html](./resources/slide-template.html) or encode [brand_icon.png](./resources/brand_icon.png) / [brand_wordmark.png](./resources/brand_wordmark.png) programmatically via Python/Node.
   - Always keep exact cropped aspect ratios (`object-fit: contain`):
     - Header lockup (`.header-brand`, `gap: 7px`): icon `31×26` + wordmark `102×26` on Pages 2–N.
     - Cover wordmark: `165×42` (`align-self: flex-start`); cover emblem: `118×100`.
     - Footer icon: `19×16`.
     - Closing badge (`gap: 8px`): icon `31×26` + wordmark `102×26`.
3. **PPTX-safe CSS**:
   - **Avoid** `backdrop-filter`, complex `clip-path`, `<canvas>`, and diagonal CSS `linear-gradient` on large backgrounds (causes banding in PPTX; use solid `#1D3E7A` with `#3A7BBF` accent bars instead).
   - Keep **15%+ whitespace** inside cards and generous horizontal padding on pill badges (`padding: 4px 16px`, `white-space: nowrap`) to prevent text wrapping/clipping in PowerPoint.
   - Keep `if (params.get('export') === '1' || navigator.webdriver)` in the `<script>` so headless exporters expand all `.slide` sections at 1:1 `1280×720` with `transform: none`.
   - Keep `@media print` with `@page { size: 1280px 720px; margin: 0; }`, `print-color-adjust: exact`, and `.slide:last-of-type { page-break-after: auto; break-after: auto; }`.
   - Add concise speaker notes via `data-pptx-notes="..."` on every `<section class="slide">`.
4. **Typography for projection (`1280×720` ≈ `0.75pt/px` in PPT)**: Keep slide titles around `31px`, primary bullets `18–20px`, card/table body text `16px+`, and footnotes `13.5px+` so slides stay comfortable to read in meeting rooms.
5. **Sequential page numbering**: Update `.footer-page` (`02 / NN` … `NN / NN`) and `#slideCounter` (`1 / NN`) to match the actual slide count.

## Procedure

1. **Read inputs**: Read the user's Markdown file (or prompt) and [slide-template.html](./resources/slide-template.html) for the base CSS/JS/logo URIs.
2. **Generate HTML**: Write `<output>.html` using the template CSS, exact Base64 logos, chosen layouts, and updated page numbers.
3. **Export PDF & PPTX** (unless the user asked for HTML only):
   Run the helper script from the workspace:
   ```powershell
   .\.agents\skills\html-slides\scripts\export-slides.ps1 -HtmlPath "<output>.html"
   ```
   *(On Windows, use `npx.cmd` instead of `npx` when PowerShell blocks `.ps1` shims; the script handles this automatically.)*
4. **Verify outputs**:
   - Confirm the `.html`, `.pdf`, and `.pptx` files exist and have non-zero sizes.
   - Visually inspect pages of the generated `.pdf` and `.pptx` (using `read_file` with `DocumentOptions` `ContentLayers: ["page_image"]`) to verify zero text overflow, intact logos, and clean alignment before reporting completion.
