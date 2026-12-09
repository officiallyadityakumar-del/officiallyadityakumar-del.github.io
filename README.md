# Aditya Kumar — Academic Website

This repository contains the source for [Aditya Kumar's academic website](https://officiallyadityakumar-del.github.io).

Built with **al-folio v1.x**, Jekyll, GitHub Pages, and Pages CMS.

## Site sections

- **Home** — profile and research interests
- **Research** — working research projects and manuscripts
- **Conjecture Archive** — numbered conjectures, evidence, proof attempts, and progress
- **Publications** — preprints, submissions, and published work, with status labels kept distinct
- **Mathematical Notes** — derivations and exploratory writing
- **Blog** — mathematical writing
- **My Bookshelf** — owned, reading, read, and to-read books
- **Moments** — curated photographs
- **About** — background and site information

## Editing content

The repository includes a [Pages CMS configuration](.pages.yml). Open [Pages CMS](https://app.pagescms.org/), connect this repository, and select the `main` branch for normal editing.

Use the `main` branch for anything you want on the live website. Each Pages CMS save creates a Git commit on the selected branch. A save to `main` triggers the production Jekyll build and publishes the result to GitHub Pages when the workflow succeeds. Saves to `editorial` are drafts only; they do not appear on the public website until they are merged into `main`.

The Pages CMS sidebar also includes **Rebuild live website**, which manually reruns the production build from `main`. You normally will not need it because saves to `main` deploy automatically.

For a new conjecture, use the Conjecture Archive form and assign the next permanent ID. Keep computational evidence, heuristics, partial proofs, and established theorems clearly distinguished.

For research entries, select an accurate status. A working manuscript is not a publication; mark work as published only after its publication details have been confirmed.

## Deployment

The `main` branch is the publishing branch. The deployment workflow builds the Jekyll site and publishes the generated files to `gh-pages`.

In the repository's **Settings → Pages**, set the publishing source to **Deploy from a branch**, then select `gh-pages` and the `/(root)` folder. Once that is configured, merges to `main` publish the site automatically.

## Privacy

This is a public repository and the website is public. Files stored in the repository—including unlisted images—are publicly accessible. Upload only material intended for public release. Remove location and device metadata from photographs before uploading. Obtain consent before publishing identifiable photographs of other people.

The school name is intentionally omitted from the public site.
