# Sean O’Connor’s résumé and CV

The one-page résumé covers software engineering experience, projects, and selected research. The academic CV lists publications, research, and teaching in more detail.

- [Résumé PDF](https://git.soconnor.dev/soconnor/resume-cv/releases/download/latest/resume.pdf)
- [Academic CV PDF](https://git.soconnor.dev/soconnor/resume-cv/releases/download/latest/cv.pdf)
- [GitHub releases](https://github.com/soconnor0919/resume-cv/releases/tag/latest)

## Build locally

Install TeX Live and `latexmk`. The résumé uses XeLaTeX with the bundled Sunderland Sans fonts. The CV uses pdfLaTeX and BibTeX. For a minimal TeX Live installation, install `enumitem`, `fontspec`, `xetex`, and `cm-super` if they are missing.

Copy `.secrets-template` to `.secrets` and fill in the contact fields. The public PDFs use the public contact fields. The private PDFs can also include a phone number.

| Command | Output |
| --- | --- |
| `make public` | `output/resume-public.pdf` and `output/cv-public.pdf` |
| `make private` | `output/resume-private.pdf` and `output/cv-private.pdf` |
| `make resume` or `make cv` | Both variants of the selected document |
| `make` or `make docker` | Both variants of both documents |
| `make clean` | Clears generated files under `build/` and `output/` |

Edit `resume.tex` and `cv.tex` for document-specific content. Shared employer names, role titles, and dates live in `shared/sections/experience.tex`. The bibliography is in `subfiles/refs.bib`.

GitHub Actions builds the public PDFs and checks the résumé page count on pull requests. Pushes to `main` also publish both the `latest` and numbered releases using the filenames `resume.pdf` and `cv.pdf`.
