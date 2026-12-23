# NUS CQT PhD thesis

A LaTeX template for the PhD programme at the Centre for Quantum Technologies, National University of Singapore. One setting switches the title page from the examination copy to the final electronic thesis.

[Open in Overleaf](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fgithub.com%2FNaixu-Guo%2Fnus-cqt-thesis%2Freleases%2Flatest%2Fdownload%2Fnus-cqt-thesis.zip) · [Download ZIP](https://github.com/Naixu-Guo/nus-cqt-thesis/releases/latest/download/nus-cqt-thesis.zip) · [Examination PDF](https://github.com/Naixu-Guo/nus-cqt-thesis/releases/latest/download/examination.pdf) · [Final PDF](https://github.com/Naixu-Guo/nus-cqt-thesis/releases/latest/download/final.pdf)

[![Final title page and a sample chapter on light passing through three polarisers](https://raw.githubusercontent.com/Naixu-Guo/nus-cqt-thesis/main/.github/preview.png)](https://github.com/Naixu-Guo/nus-cqt-thesis/releases/latest/download/final.pdf)

## Start writing

Use **pdfLaTeX** with `main.tex` as the root file. In Overleaf you can also choose **New Project → Upload Project** and select the ZIP. On a computer with a full TeX Live installation, run the following in the project directory.

```sh
latexmk -pdf -halt-on-error main.tex
```

The command runs BibTeX and resolves the cross-references. Open `main.pdf` to check the result. TeX Live supplies the fonts. The example compiles without shell escape or external graphics.

1. Edit [metadata.tex](metadata.tex). Enter your name as registered, your qualifications without the outer brackets, the approved title and the **year of first submission**. Keep that year after revisions. The title and author also populate the PDF properties.
2. Edit [frontmatter.tex](frontmatter.tex). Check the declaration, enter its date in `metadata.tex` and replace the acknowledgements and summary. Remove any unused list commands.
3. Replace the examples in [chapters/](chapters/) and [references.bib](references.bib). Add each new chapter with `\input{chapters/filename}` in [main.tex](main.tex). The bibliography precedes the appendices. The example table uses `booktabs` and the plot uses TikZ. Both packages can be removed with the examples.

Keep your own thesis in a **private** project. The examination switch only changes the PDF. It cannot hide anything in shared source files or Git history.

## Which title page?

Set one line in `metadata.tex`. Replace the sample names before submitting.

| Stage | Setting | Names on the title page |
| --- | --- | --- |
| CQT examination | `\finalsubmissionfalse` | Candidate and thesis advisor, with any co-advisors. Leave examiner names out. |
| Approved final thesis for ETD | `\finalsubmissiontrue` | Also include every appointed examiner, including those who did not attend the defence. |

Spell out academic ranks. Put internal examiners first and give each external examiner's primary affiliation. Follow the names and roles confirmed by your programme. Separate people with `\\`. For example, replace the empty co-advisor field with

```tex
\newcommand{\CoAdvisors}{Professor Full Name, Co-Advisor\\
                         Associate Professor Full Name, Co-Advisor}
```

The class labels the main advisor automatically when there are co-advisors. It reports empty required fields, an empty final examiner list or a title page that is too tall. It cannot detect placeholder names or verify who served on the committee.

## Before submission

- Review the declaration against your own work. When AI use requires disclosure, fill in `\AIDisclosure` with a specific account of the tools, where you used them and what they did. An empty field prints no AI statement. Follow any further disclosure or citation instructions from your programme.
- Keep the English **Summary** within 500 words. The separate short abstract requested by CQT for examiner nomination is about 150 words. Check the limit shown by the submission system for each form.
- Add lists of illustrations and symbols after the list of figures when applicable. For long captions, use `\caption[Short list entry]{Full caption.}`. Check page numbers, wide equations and figures in the finished PDF. Confirm your word limit and permissions for reused material.
- Check the actual PDF you plan to submit. Look for sample text and unresolved citations. Confirm the title page matches the submission stage.

## Format and sources

This unofficial template targets **NUSGS.073/22, 15 September 2025**, sections 3–7 of the [NUS guidelines on research thesis format](https://myportal.nus.edu.sg/studentportal/nusgs/gd/docs/Guidelines-on-Format-of-Research-Thesis.pdf). The two title pages follow the CQT first-submission sample from May 2026 and the final submission instructions from October 2026. Check your own CQT instructions and the [NUS final submission guide](https://myportal.nus.edu.sg/studentportal/nusgs/gd/docs/Instructions-on-Final-Thesis-Submission.pdf) for changes. The NUS portal requires sign-in.

[nus-cqt.cls](nus-cqt.cls) uses the standard `report` class. It sets A4 paper, 1.5-inch side margins and at least 1 inch above and below. The body uses 12 pt Times-style type with double spacing. Captions and footnotes are single-spaced. Figure and table lists use single spacing within entries and double spacing between entries. The title page has no printed number. Centred footers use Roman numerals for the preliminary pages and restart at 1 for the main text.

The original template code and examples are available under the [MIT License](LICENSE). The prescribed declaration is attributed to NUS.
