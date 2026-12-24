# bektemir.github.io

Personal academic website of Bektemir Ysmailov. Plain HTML and CSS: no framework, no build step, no dependencies to maintain. Free hosting on GitHub Pages.

Live address (once published): **https://bektemir.github.io**

## What's in this folder

| File | What it is |
|---|---|
| `index.html` | The whole site: intro, research, teaching, contact. Also holds the structured data (schema.org JSON-LD) that search engines and AI assistants read. |
| `styles.css` | Design. Colours for light and dark mode are the variables at the top. |
| `photo.jpg` | Headshot (square, 720 px). |
| `papers/` | PDFs linked from the site: working papers, and accepted manuscripts of the published papers (each carries a licence and DOI note at the top of page 1). |
| `papers/*.html` | One page per paper: summary, abstract, key findings, data and method, citation. Each also carries the scholarly metadata (Google Scholar `citation_*` tags and JSON-LD) that indexes and AI assistants read. |
| `Ysmailov_CV.pdf` | Public CV, rebuilt by `update_cv.sh`. |
| `update_cv.sh` | Rebuilds the public CV from your LaTeX source (and optionally publishes it). |
| `llms.txt` | Plain-text summary of the site for AI assistants (the emerging `llms.txt` convention). |
| `sitemap.xml`, `robots.txt` | Help search engines find and index the site. |
| `favicon.svg` | Browser-tab icon. |
| `.nojekyll` | Tells GitHub Pages to serve the files as they are. |
| `.gitignore` | Files that must never be published (recovery codes, the original photo upload, local tooling). |

## Publish for the first time

1. On GitHub, signed in as `bektemir`, create a **new public repository** named exactly **`bektemir.github.io`**. Leave it empty (no README, no licence).
2. Upload the files. Either:
   - **Easiest:** ask Claude Code to "push the site to GitHub" (it runs the git commands below), or
   - Run them yourself in this folder:
     ```bash
     git init -b main
     git add .
     git commit -m "Launch personal website"
     git remote add origin https://github.com/bektemir/bektemir.github.io.git
     git push -u origin main
     ```
3. On GitHub: repository → **Settings → Pages** → Source: **Deploy from a branch**, Branch: **main**, folder **/ (root)** → Save.
4. Wait a minute or two, then open https://bektemir.github.io.

Before step 2, check `git status` shows no file you don't want public. `.gitignore` already excludes `github-recovery-codes.txt`, but that file is better kept in a password manager than in this folder.

## After it's live

- **Google Scholar:** Edit profile → Homepage → `https://bektemir.github.io`.
- **SSRN, LinkedIn, NU faculty page:** point their website fields to the new address.
- **Old Google Site:** replace its content with a single line linking to the new site (or unpublish it), so there is one canonical page.
- **Google Search Console** (free): add the site and submit `https://bektemir.github.io/sitemap.xml` so Google indexes it quickly.

## Updating the site

Ask Claude Code, e.g. "add my new paper to the website" or "move the non-compete paper to publications". By hand:

- **New or changed paper:** copy an existing `<article class="paper">` block in `index.html` and edit it. Give the `aria-controls` / `id` pairs a new short slug (e.g. `abs-newpaper`, `bib-newpaper`). Add the same paper to the JSON-LD block in the `<head>` and to `llms.txt`.
- **Paper page:** copy an existing page in `papers/` (e.g. `papers/genai-fc-index.html`), edit the text, and update the `citation_*` tags and the JSON-LD block in its `<head>`. Keep the page in `papers/` next to its PDF (Google Scholar expects that). Link it from the paper's title in `index.html`, and add it to `llms.txt` and `sitemap.xml`.
- **New working-paper PDF:** replace the file in `papers/` and keep the same file name, so old links keep working.
- **Every update:** change "Last updated" in the footer and `<lastmod>` in `sitemap.xml`.
- Then commit and push; GitHub Pages republishes within a minute.

## Updating the CV

The CV on the site (`Ysmailov_CV.pdf`) is the public version of your LaTeX CV: NU email only, no phone, no references, no teaching ratings. It is built from `cv/academic-cv-public.tex`, which loads `cv/academic-cv.tex` with the public switch on, so you only ever edit `academic-cv.tex`.

After editing your CV, run in this folder:

```bash
./update_cv.sh --push
```

That rebuilds the public PDF, copies it here, and publishes it. Without `--push` it only rebuilds and copies.

## Not on the site yet (by choice)

References and a news section.

## Preview locally

```bash
python3 -m http.server 8000
```
then open http://localhost:8000.
