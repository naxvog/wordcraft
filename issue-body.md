This issue tracks how close WordCraft's DOCX → PDF output is to Word's, measured with the
[docxide-pdf](https://github.com/sverrejb/docxide-pdf) test suite, and what each open PR that touches layout,
rendering, fonts, DOCX reading or PDF export does to that score. It's regenerated as benches finish; last updated 2027-01-01 12:53 UTC.

## Summary for reviewers

`main` fe0abc244 scores **76.12** SSIM against Word's PDFs; docxide-pdf, in the same setup, scores 88.84
(12.7 points ahead). That's with every craft-libs crate at craft-libs `main` f36e43689, as for every PR below;
with the craft-libs versions `main` pins it scores 76.12, so +0.00 waits in craft-libs
for a PR that updates the pins. Merging the 13 PRs under *Merge next* and *Not ready yet*, in this order, gives **79.90 (+3.78)**,
measured on one branch with all of them merged (see *Combined branch*).

### Merge next

Ranked by what each adds on its own, with green CI and no changes requested. They merge cleanly with `main` and with
each other in this order, together with the PRs under *Not ready yet*. A row marked
stale was measured before the PR got new commits, or before `main` changed files it changes too; it's rerun in the
next round.

| PR | Author | What it changes | SSIM Δ | Fixtures | Worst fixture | CI | Review | Size | Head, measured on `main` |
|---|---|---|---|---|---|---|---|---|---|
| #12209 | naxvog | PDF: text, underlines and borders sit on the print grid Word for Mac uses | **+1.867** | 740↑ 191↓ | case90 -12.9 | ✅ | – | +978 −35 | `1af55b059` on `7b66e8b8c`, 5 d ago |
| #12195 | naxvog | Layout: a table without a style takes the default table style's indent, as in Word | **+0.665** | 23↑ 0↓ | – | ✅ | – | +83 −18 | `3674d8eb9` on `7b66e8b8c`, 5 d ago |
| #12201 | naxvog | Layout: text moved down by floating tables and objects starts where Word starts it | **+0.456** | 21↑ 0↓ | – | ✅ | – | +608 −68 | `1805ce2ee` on `7b66e8b8c`, 5 d ago |
| #12196 | naxvog | Layout: line heights and breaks as in Word for tabs, top alignment, no-break spaces and justified lines | **+0.400** | 24↑ 0↓ | – | ✅ | – | +393 −116 | `ac8b863f9` on `7b66e8b8c`, 5 d ago |
| #12202 | naxvog | Layout: paragraph boxes, double borders and page breaks in text frames as in Word | **+0.071** | 13↑ 0↓ | – | ✅ | – | +485 −121 | `9c52dd6b3` on `f36e43689`, today |
| #11794 | pakiat | Layout: a row split at a page end counts the paragraph spacing in its cells, as in Word | **+0.033** | 3↑ 1↓ | croatian_grant_guidelines -0.6 | ✅ | – | +3886 −180 | `47caed6b0` on `f36e43689`, today |
| #10259 | carnogursky | Layout: a continuous section on different paper starts a new page | **+0.008** | 1↑ 0↓ | – | ✅ | – | +63 −4 | `679e761a8` on `3f4b6100e`, 20 d ago |
| #2674 | finwarman | Reserve font math leading in equation line metrics | **+0.005** | 1↑ 1↓ | pendulum_mechanics_oscillation_lab -1.8 | ✅ | – | +229 −9 | `8812f4d7d` on `0b4a2d362`, 6 d ago |
| #10716 | Andr1mon | Fonts: substitute missing narrow sans faces and honour fontconfig aliases | **+0.003** | 29↑ 17↓ | japanese_interlibrary_loan -25.7 | ✅ | – | +1651 −27 | `82d78ddcf` on `51c346373`, 7 d ago |
| #12604 | OPUZZLES | Layout: paint floating tables above paragraph shading (#7728) | **+0.001** | 1↑ 0↓ | – | ✅ | – | +398 −25 | `8368bc3d2` on `f36e43689`, today |

### Not ready yet

These raise the score too, but their CI fails or is still running, or a reviewer requested changes. The score says
nothing about whether the code is right; fix those first.

| PR | Author | What it changes | SSIM Δ | Fixtures | Worst fixture | CI | Review | Size | Head, measured on `main` |
|---|---|---|---|---|---|---|---|---|---|
| #5808 | kevinj24fr | Layout: an exactly spaced line puts its baseline 0.8 of its height down | **+0.131** | 7↑ 2↓ | continued-gap-cell-after0-before4 -6.9 | ✅ | changes requested | +101 −9 | `260446428` on `12beae406`, 11 d ago |
| #12535 | StrajnarFilip | Layout: set size, bold and italic separately for East Asian text (#12522) | **+0.005** | 2↑ 0↓ | – | ❌ | – | +382 −108 | `e13336138` on `f36e43689`, today |
| #2645 | OPUZZLES | #2532: keep imported picture soft edges | **+0.002** | 1↑ 0↓ | – | ✅ | changes requested | +322 −41 | `ab6f45513` on `f36e43689`, today |

### Needs a look

PRs above that also make a fixture worse by more than 5 SSIM points, and interactions between PRs:

- **#12209** (naxvog): case90 -12.9, case88 -12.9, case120 -12.6, case118 -12.4 (+187 more)
- **#5808** (kevinj24fr): continued-gap-cell-after0-before4 -6.9, text_align_center_mixed -0.8
- **#10716** (Andr1mon): japanese_interlibrary_loan -25.7, indonesian_school_admission_checklist -20.3, leading-picture-image-overflow -10.2, full-width-float-empty-anchor -8.4 (+13 more)
- **Interaction found:** #3821 and #2792 together dropped the six `nested-floats-spaced-text-*` fixtures from 92.5 to 31.2 SSIM on suite v66; neither changes them alone. Since #6603 the DOCX reader is `craft-docx` in craft-libs. #3821's reader change landed there as storytold/craft-libs#1278 (`1f96d6b6`), so #3821 has in effect landed first: it is now a craft-libs `rev` update plus its test and docs. #2792 has to move to `craft-docx` too. Its reader puts a `w:tblCellMar` that sets only some sides into `partial_cell_margins` and leaves `cell_margins` empty, which storytold/craft-libs#1278 reads as "no margins" and sets all four sides to 0. In `craft-docx`, #2792 should read `partial_cell_margins` and fill only the sides a partial `w:tblCellMar` leaves out, instead of keeping 0 for every side. Until then #2792 stays out of *Merge next*.
- **Interaction found:** #2523 and #5455 together drop `continuous-context-frame1-same0-ctx1` from 98.5 to 51.3 SSIM on suite v66; neither changes it alone (a probe round merged only these two). There the continuous section break sits on an empty framed paragraph of another style. #5455 makes a section's closing mark the paragraph above for the next paragraph's contextual spacing, in `place_para` after the mark is laid out; #2523 places framed paragraphs in `place_framed_para`, which returns at the top of `place_para`, before that. So the paragraph after the break is compared with the one before the mark, matches its style and drops its 12 pt space before, which Word keeps. Whichever lands second should leave a section's empty closing mark to the normal path, or set `pb.prev` for it in the framed path as #5455 does.
- Left out of *Merge next* on purpose: #2792 (see *Combined branch*).

### Would help, needs a rebase

These raised the score when they were benched, but now conflict with `main` in code.

| PR | Author | What it changes | SSIM Δ | Fixtures | Worst fixture | CI | Review | Size | Head, measured on `main` |
|---|---|---|---|---|---|---|---|---|---|
| #2523 | D13GOOOO | Text frames in the body go where their frame puts them (#2406) | **+0.807** | 29↑ 12↓ | frame-balanced-columns -41.3 | ✅ | changes requested | +770 −41 | `0edeb3c58` on `d6b5b16bb`, 45 d ago |
| #10672 | naxvog | Layout: a text-wrapping break that clears floats starts the next line below them | **+0.736** | 34↑ 2↓ | case128 -26.0 | ✅ | – | +864 −91 | `48d1198a3` on `0b4a2d362`, 6 d ago |
| #6497 | Menonro | Layout: an empty paragraph after a nested table ends its cell without a line (#6496) | **+0.553** | 34↑ 4↓ | case51 -50.4 | ✅ | – | +92 −5 | `b73b9ab4a` on `a46af76c7`, 36 d ago |
| #1172 | naxvog | Layout: exact-spaced picture lines, page-bottom leading under borders and in keep with next, paragraph border groups take between borders and end at page breaks | **+0.129** | 6↑ 1↓ | text_align_center_mixed -0.8 | ✅ | – | +2891 −320 | `628eaa157` on `2ba68412b`, 6 d ago |
| #6632 | Menonro | Fonts: a line in Caladea takes Cambria's ascent and descent (#6631) | **+0.128** | 28↑ 8↓ | slovak_pedagogical_practice_agreement -40.0 | ✅ | – | +29 −5 | `d71fd10fa` on `58cc5b81e`, 30 d ago |
| #5095 | dfgodvan | Layout: keep with next lets the last line's leading run into the bottom margin, as when the line is placed | **+0.071** | 3↑ 0↓ | – | ✅ | – | +670 −68 | `a59d654c9` on `3f4b6100e`, 20 d ago |
| #6571 | Menonro | Layout: a non-breaking hyphen the font lacks is drawn as Word draws it, on a line no taller (#6570) | **+0.060** | 9↑ 0↓ | – | ✅ | – | +159 −12 | `01b69ba21` on `a46af76c7`, 36 d ago |
| #6606 | Menonro | Layout: a table sized by its columns takes them from its cells and is narrowed to the room it has (#6604) | **+0.054** | 11↑ 5↓ | case51 -51.4 | ✅ | – | +764 −62 | `44dc59fc3` on `a46af76c7`, 36 d ago ⚠ stale: new commits |
| #6542 | Menonro | Layout: the room borders take in a table row: double and triple borders, shared edges, every cell of the row (#6540) | **+0.032** | 4↑ 2↓ | turkish_chemistry_course_plan -2.3 | ✅ | – | +230 −26 | `af94b1313` on `a46af76c7`, 36 d ago |
| #6566 | Menonro | Layout: text in a shape keeps clear of half its outline's width (#6564) | **+0.029** | 18↑ 9↓ | text-box-table-autofit-wide -4.0 | ✅ | – | +409 −25 | `d034736ce` on `0b4a2d362`, 6 d ago |
| #4065 | jpc7k1 | Layout: a long note referenced on a paragraph's last lines continues below them, as in Word (#3820) | **+0.027** | 1↑ 0↓ | – | ✅ | – | +123 −16 | `7fce65fcc` on `9a6d89420`, 46 d ago |
| #6586 | Menonro | Layout: every part of an at-least row split across pages is at least that tall (#6585) | **+0.020** | 2↑ 0↓ | – | ✅ | – | +216 −33 | `21501d8b3` on `a46af76c7`, 36 d ago ⚠ stale: new commits |
| #6646 | Menonro | Layout: the part of an at-least row left on a page lines its cells up within the row's least height (#6645) | **+0.020** | 2↑ 0↓ | – | ✅ | – | +598 −45 | `20477ecbc` on `58cc5b81e`, 30 d ago ⚠ stale: new commits |
| #5170 | ro-legal-docx | Layout: ignore trailing spacing after footnote separators | **+0.019** | 1↑ 0↓ | – | ✅ | – | +338 −9 | `140af517c` on `129230011`, 43 d ago ⚠ stale: new commits |
| #2463 | Nghiathan13 | Layout: a paragraph-anchored floating table that doesn't fit runs on across pages (#2359) | **+0.017** | 1↑ 2↓ | pendulum_mechanics_oscillation_lab -25.4 | ✅ | changes requested | +239 −23 | `dcf186c7f` on `129230011`, 43 d ago |
| #2493 | finwarman | Close split table fragments at fitted content | **+0.015** | 5↑ 0↓ | – | ✅ | – | +740 −34 | `a4f4b668b` on `9a6d89420`, 46 d ago ⚠ stale: new commits |
| #10868 | melodysdreamj | Draw text in a missing East Asian, Hebrew or Devanagari font in a face of its kind | **+0.013** | 3↑ 4↓ | cjk_fullwidth_opener_breaks -2.3 | ✅ | – | +301 −5 | `98c6d4fbe` on `f47410e44`, 17 d ago |
| #6966 | zfgf11 | #6958: use Arial fallback chain for Arabic script when font is missing | **+0.012** | 1↑ 0↓ | – | ✅ | – | +138 −32 | `23b42dc6d` on `3f4b6100e`, 20 d ago |
| #2465 | finwarman | Retain minimum heights on split-row continuations | **+0.010** | 2↑ 0↓ | – | ✅ | changes requested | +179 −14 | `06741cf45` on `9a6d89420`, 46 d ago |
| #4840 | ro-legal-docx | Layout: continue oversized cantSplit rows across pages | **+0.010** | 2↑ 0↓ | – | ✅ | – | +533 −13 | `f770eb1d9` on `a46af76c7`, 36 d ago |
| #6640 | Menonro | Layout: where a page ends inside a table row, the closing border has its room, and a nested row that can't split goes on whole (#6638) | **+0.009** | 2↑ 0↓ | – | ✅ | – | +1034 −80 | `604efc82e` on `5ac7c9664`, 46 d ago ⚠ stale: new commits |
| #6808 | vangel76 | Estimate line height for Persian and Arabic text when a font is missing | **+0.008** | 1↑ 0↓ | – | ✅ | changes requested | +413 −17 | `2a82589f4` on `12beae406`, 11 d ago ⚠ stale: new commits |
| #6538 | Menonro | Fonts: a space character the font lacks comes from its installed metric twin (#6513) | **+0.005** | 2↑ 0↓ | – | ✅ | – | +200 −7 | `ca2ee3192` on `c48449913`, 40 d ago |
| #2508 | Nghiathan13 | Layout: field results mixing scripts draw each glyph in its own face (#2491) | **+0.004** | 2↑ 1↓ | field-result-formatting -0.9 | ✅ | – | +188 −14 | `0b8fea2f7` on `d6b5b16bb`, 45 d ago |
| #4638 | arcanii | Fonts: Japanese text falls back to a Japanese font, not a Chinese one | **+0.003** | 1↑ 0↓ | – | ✅ | changes requested | +410 −26 | `074ecd06d` on `58cc5b81e`, 30 d ago |
| #6509 | Menonro | Layout: a word stays on its line only if it is no more than a thousandth of a point too wide (#6508) | **+0.002** | 2↑ 1↓ | case61 -0.8 | ✅ | – | +60 −4 | `4cfe9ffd1` on `a46af76c7`, 36 d ago |
| #6620 | Menonro | Layout: the text after a centre tab stays within its line (#6619) | **+0.002** | 3↑ 1↓ | carbon_farming_initiative_rule -1.3 | ✅ | – | +384 −36 | `4b79e28d8` on `c6c2a816e`, 40 d ago |
| #11411 | pakiat | Tables: turned text needs only its lines' height across an autofit column | **+0.002** | 1↑ 0↓ | – | ✅ | – | +2456 −124 | `2b8b994b4` on `12beae406`, 11 d ago |
| #2502 | gokalpgecekusu | Layout: a square-wrapped logo in the default header is drawn and pushes the body down | **+0.002** | 1↑ 2↓ | swiss_materials_extraction_zone_guidance -10.2 | ✅ | changes requested | +351 −25 | `6b8c13838` on `3f4b6100e`, 20 d ago |
| #3588 | dpkruse | #3585: automatic text is white on dark cell and paragraph shading | **+0.001** | 1↑ 0↓ | – | ✅ | – | +798 −50 | `739f2962d` on `d6b5b16bb`, 45 d ago ⚠ stale: new commits |
| #6526 | finwarman | Layout: behind-text objects in table cells paint by z-order | **+0.001** | 1↑ 0↓ | – | ✅ | changes requested | +187 −42 | `0ec8f9a60` on `5ac7c9664`, 46 d ago ⚠ stale: new commits |
| #7060 | mmazzieri | Layout: a private-use character its font lacks draws that font's missing glyph (#7058, #7059) | **+0.001** | 1↑ 0↓ | – | ✅ | – | +113 −11 | `da283a5fd` on `58cc5b81e`, 30 d ago |
| #5630 | kennyfs | Layout: a table in a text frame floats where the frame says | **+0.001** | 1↑ 0↓ | – | ✅ | – | +362 −24 | `e43415431` on `5ac7c9664`, 46 d ago ⚠ stale: new commits |
| #5166 | ro-legal-docx | Layout: keep headings with following inline tables | **+0.001** | 1↑ 0↓ | – | ✅ | – | +325 −3 | `349e546a1` on `a46af76c7`, 36 d ago |
| #2533 | finwarman | Fit floating text box frames to their content | **+0.001** | 1↑ 0↓ | – | ✅ | changes requested | +1742 −34 | `8073a9009` on `9a6d89420`, 46 d ago |
| #6622 | Menonro | Layout: the spaces before a justified line's first character don't shrink and give no room for it (#6621) | **+0.001** | 1↑ 0↓ | – | ✅ | – | +76 −15 | `fc0439eda` on `5ac7c9664`, 46 d ago |

**Coverage:** 381 PRs benched (108 change the score), 68 of them stale; 0 queued for the
next round; 684 conflict with `main`.

<details><summary><b>How it's measured</b></summary>

- **Suite:** docxide-pdf's fixtures (1220 DOCX files with Word's own PDF export as the reference: handcrafted
  `cases/`, `hyphenation/` and real-world `scraped/` documents). The WordCraft harness is an opt-in suite module on
  the fork branch [naxvog/docxide-pdf/tree/wordcraft-comparison](https://github.com/naxvog/docxide-pdf/tree/wordcraft-comparison) (`tests/suite/wordcraft_comparison.rs`):
  `WORDCRAFT_CLI=<wordcraft-cli> cargo test --release --test suite wordcraft_comparison -- --nocapture`.
  It converts every fixture with `wordcraft-cli convert`, rasterises at 150 dpi with mutool and scores each page
  with the suite's own Jaccard (ink overlap) and SSIM.
- **Line match:** [textcmp.py](https://gist.github.com/naxvog/54e2039e999cdeacfc0ed59b8da3c6e6) compares the text lines of both PDFs.
- **Scores** are means over all fixtures, strict: a page WordCraft doesn't produce counts as 0. Deltas are in
  percentage points of that mean, so a fix that perfects one fixture moves it by at most ~0.1.
- **Per PR:** the PR is merged into the round's baseline (`main` at the start of the round, with craft-libs as below)
  and the whole suite is rerun; its delta is against that baseline. Conflicts in files `wordcraft-cli` doesn't build (documentation,
  translation catalogs, the UI crate, the desktop and web apps, tests) take main's side, which can't change a PDF;
  PRs with conflicts in anything else are not benched. A fixture counts as changed at ±0.1 SSIM points; gains and
  regressions list fixtures that moved by more than 0.5.
- **Rounds:** a new baseline whenever `main` moves; a PR is rerun when it gets new commits, or when its result
  changed fixtures and `main` has since changed a rendering file it changes too. PRs that change no file in
  `crates/{docx,layout,render,pdf,fonts}/src` aren't benched (in 321 runs, none of them changed a fixture),
  unless they move a git dependency.
- **craft-libs:** since #6603 and #6661 the DOCX and RTF readers, zip and image decoding are
  [craft-libs](https://github.com/storytold/craft-libs) crates, so a reader fix lands there and reaches WordCraft
  through a PR that moves the craft-libs pins in `Cargo.toml`. Every run (baseline, PRs, combined branches) builds
  with all craft-libs crates at the craft-libs `main` commit of the round's start, so a PR is measured on its own
  code, not on craft-libs changes its pins carry; the summary says how much craft-libs `main` adds to the versions
  `main` pins. A PR that builds only with other craft-libs versions is listed under *Not benched*.
- **Safety:** PR code is built and run in containers without network or capabilities, with their own cargo caches,
  seeing the suite read-only; dependencies are downloaded without running any of the PR's code.
- **Environment:** Linux container, debug build of `wordcraft-cli` (the layout code is the same as release), fonts
  from Debian packages plus Microsoft's core web fonts. Calibri, Cambria, Aptos and the other Office fonts are
  not installed, so WordCraft draws those documents in metric-compatible substitutes (Carlito, Caladea, …) while
  Word's references use the originals. docxide-pdf runs in the same container without its private font set.

| `main` fe0abc244 | SSIM | Jaccard | Pages matching | Line match |
|---|---|---|---|---|
| WordCraft | 76.12 | 58.01 | 1187/1220 | 94.1 |
| docxide-pdf (for reference) | 88.84 | 79.41 | 1203/1220 | 95.2 |

</details>

<details><summary><b>Every PR that changes the score (108)</b></summary>

Sorted by SSIM change. The sum of these rows is not what all of them together would give: several touch the
same fixtures (see *Combined branch*).

| PR | Author | What it changes | SSIM Δ | Jaccard Δ | Pages Δ | Fixtures changed | Biggest gains | Regressions | Head, measured on `main` |
|---|---|---|---|---|---|---|---|---|---|
| #12209 | naxvog | PDF: text, underlines and borders sit on the print grid Word for Mac uses | +1.867 | +4.430 | +0 | 1090 (740↑ 191↓) | turkish_association_expulsion_precedent +20.2, tab-leader-fill +15.6, case198 +15.5 (+737 more) | case90 -12.9, case88 -12.9, case120 -12.6 (+188 more) | `1af55b059` on `7b66e8b8c`, 5 d ago |
| #2523 | D13GOOOO | Text frames in the body go where their frame puts them (#2406) | +0.807 | +0.810 | +1 | 43 (29↑ 12↓) | frame-float-clearance-f1-y1000-h700 +83.8, frame-float-clearance-f0-y400-h400 +80.5, frame-float-clearance-f1-y400-h700 +77.9 (+26 more) | frame-balanced-columns -41.3, frame-moved-space-before -29.8, case128 -26.0 (+9 more) | `0edeb3c58` on `d6b5b16bb`, 45 d ago |
| #10672 | naxvog | Layout: a text-wrapping break that clears floats starts the next line below them | +0.736 | +1.054 | +0 | 37 (34↑ 2↓) | clear-break-mark-line +66.8, section-clear-mark-continuous-modern +45.7, section-clear-mark-ordinary +45.4 (+31 more) | case128 -26.0, indonesian_benchmarking_guide -0.6 | `48d1198a3` on `0b4a2d362`, 6 d ago |
| #12195 | naxvog | Layout: a table without a style takes the default table style's indent, as in Word | +0.665 | +0.660 | +0 | 24 (23↑ 0↓) | cell-paragraph-bottom-split-cell +72.6, period-after-space-filler-period-normal +70.7, period-after-space-filler-period-small +70.4 (+20 more) | – | `3674d8eb9` on `7b66e8b8c`, 5 d ago |
| #6497 | Menonro | Layout: an empty paragraph after a nested table ends its cell without a line (#6496) | +0.553 | +0.587 | -1 | 40 (34↑ 4↓) | case118 +36.9, nested_table_nested_inline +36.5, case120 +36.5 (+31 more) | case51 -50.4, connector-paragraph-anchor-240 -13.7, full-width-float-empty-anchor -10.3 (+1 more) | `b73b9ab4a` on `a46af76c7`, 36 d ago |
| #12204 | naxvog | Layout: floating tables keep Word's room at their edges, in cells too | +0.479 | +0.545 | +0 | 45 (38↑ 4↓) | negative-x-nested-x-142-y-33-w4820-n4 +30.7, negative-x-nested-x-142-y1-w4820-n4 +27.0, negative-x-nested-x-142-y-33-w4820-n0 +26.4 (+35 more) | advocacy_initiative_newsletter_2013 -6.4, nested-floats-spaced-text-short-spacers -6.1, nested-float-align-m15-center-o0-i0 -1.9 (+1 more) | `17b8e3c71` on `7b66e8b8c`, 5 d ago |
| #12201 | naxvog | Layout: text moved down by floating tables and objects starts where Word starts it | +0.456 | +0.447 | +0 | 21 (21↑ 0↓) | connector-paragraph-anchor-0 +62.4, connector-paragraph-anchor-240 +47.2, section-mark-beside-floating-table +44.8 (+18 more) | – | `1805ce2ee` on `7b66e8b8c`, 5 d ago |
| #12196 | naxvog | Layout: line heights and breaks as in Word for tabs, top alignment, no-break spaces and justified lines | +0.400 | +0.484 | +1 | 28 (24↑ 0↓) | leading-tab-large-first +59.1, top-aligned-lowered-run +48.9, romanian_quality_evaluation_strategy +46.8 (+21 more) | – | `ac8b863f9` on `7b66e8b8c`, 5 d ago |
| #12199 | naxvog | Layout: lines in missing East Asian fonts, character borders and empty section marks take Word's room (#12066) | +0.220 | +0.224 | +1 | 16 (10↑ 4↓) | international_terrorism_thesis +66.3, geneva_waste_facility_permit_request +60.0, run-borders +56.1 (+7 more) | tabbed_cjk_justify -21.5, cjk_run_boundary_breaks -16.5, cjk_fullwidth_opener_breaks -9.3 (+1 more) | `b7edea4fe` on `7b66e8b8c`, 5 d ago |
| #12427 | frandavid100 | Layout: usual fonts that are not installed keep about the room they would take | +0.190 | +0.183 | +2 | 57 (46↑ 6↓) | estonian_community_development_grant +43.6, renewable_dispatch_committee_agenda +41.2, fullwidth-float-empty-clear +22.9 (+43 more) | full-width-float-empty-anchor -3.2, header-textbox-line-metrics-center -2.6, header-textbox-line-metrics-bottom -2.5 (+3 more) | `b96456d66` on `f36e43689`, today |
| #12203 | naxvog | Layout: text boxes cut off oversized pictures, end tables and start dashes as in Word | +0.137 | +0.179 | +0 | 10 (9↑ 1↓) | shape-outline-dash +37.7, textbox-inline-image-text-clip +35.9, text-box-table-header +34.6 (+6 more) | shape-outline-dash-cells -1.2 | `8849e84e8` on `7b66e8b8c`, 5 d ago |
| #5808 | kevinj24fr | Layout: an exactly spaced line puts its baseline 0.8 of its height down | +0.131 | +0.356 | +0 | 33 (7↑ 2↓) | nested-table-keep-next +53.8, heading-keep-next-exact +52.1, keep-next-inline-image +44.5 (+4 more) | continued-gap-cell-after0-before4 -6.9, text_align_center_mixed -0.8 | `260446428` on `12beae406`, 11 d ago |
| #1172 | naxvog | Layout: exact-spaced picture lines, page-bottom leading under borders and in keep with next, paragraph border groups take between borders and end at page breaks | +0.129 | +0.101 | +0 | 7 (6↑ 1↓) | case49 +43.4, case4 +39.6, feminist_voice_dissertation +38.2 (+3 more) | text_align_center_mixed -0.8 | `628eaa157` on `2ba68412b`, 6 d ago |
| #6632 | Menonro | Fonts: a line in Caladea takes Cambria's ascent and descent (#6631) | +0.128 | +0.357 | +0 | 60 (28↑ 8↓) | welsh_palliative_care_abstract_form +61.2, case20 +20.2, handels_messiah_biblical_analysis +14.6 (+25 more) | slovak_pedagogical_practice_agreement -40.0, oahu_burial_council_minutes -1.8, eco_int_agriculture_registration -1.0 (+5 more) | `d71fd10fa` on `58cc5b81e`, 30 d ago |
| #12202 | naxvog | Layout: paragraph boxes, double borders and page breaks in text frames as in Word | +0.071 | +0.018 | +3 | 19 (13↑ 0↓) | paragraph-border-styles +38.4, frame-ends-with-page-break +21.7, frame-page-break-opens-column +11.0 (+10 more) | – | `9c52dd6b3` on `f36e43689`, today |
| #5095 | dfgodvan | Layout: keep with next lets the last line's leading run into the bottom margin, as when the line is placed | +0.071 | +0.058 | +0 | 3 (3↑ 0↓) | case49 +43.4, case4 +39.6, uk_commercial_lease_template +3.7 | – | `a59d654c9` on `3f4b6100e`, 20 d ago |
| #6571 | Menonro | Layout: a non-breaking hyphen the font lacks is drawn as Word draws it, on a line no taller (#6570) | +0.060 | +0.101 | +1 | 10 (9↑ 0↓) | western_australia_owner_drivers_act +21.0, carbon_farming_initiative_rule +15.4, bush_fires_act_comparison +9.7 (+6 more) | – | `01b69ba21` on `a46af76c7`, 36 d ago |
| #6606 | Menonro | Layout: a table sized by its columns takes them from its cells and is narrowed to the room it has (#6604) | +0.054 | +0.041 | -1 | 19 (11↑ 5↓) | case100 +32.4, case101 +23.7, text-box-table-autofit-wide +22.7 (+8 more) | case51 -51.4, nested-autofit-padding-d2-p108-w4200 -11.1, victorian_universal_design_policy -2.7 (+2 more) | `44dc59fc3` on `a46af76c7`, 36 d ago ⚠ stale: new commits |
| #6652 | pakiat | Tables: a cell's text stays clear of a side border wider than twice its margin | +0.054 | +0.053 | +0 | 32 (20↑ 1↓) | case195 +6.4, case199 +6.2, case194 +6.2 (+17 more) | indonesian_school_admission_checklist -1.6 | `2adedaa10` on `12beae406`, 11 d ago |
| #10671 | naxvog | Layout: character scale (w:w) measures each scaled advance like Word | +0.051 | +0.046 | +0 | 1 (1↑ 0↓) | char-scale-widths +62.6 | – | `b9c3e250b` on `848ca3afe`, 20 d ago |
| #10975 | pakiat | Layout: a split table row closes under its last line and keeps its minimum height on every page | +0.044 | +0.046 | +0 | 19 (6↑ 0↓) | master_thesis_learning_agreement +20.6, table-row-split-lines +14.9, nabl_lab_preassessment_guidelines +13.4 (+3 more) | – | `3c90a0f48` on `12beae406`, 11 d ago |
| #11794 | pakiat | Layout: a row split at a page end counts the paragraph spacing in its cells, as in Word | +0.033 | +0.034 | +0 | 5 (3↑ 1↓) | radiographer_interventional_job_desc +21.8, nabl_lab_preassessment_guidelines +15.7, continued-gap-cell-after0-before4 +2.5 | croatian_grant_guidelines -0.6 | `47caed6b0` on `f36e43689`, today |
| #6542 | Menonro | Layout: the room borders take in a table row: double and triple borders, shared edges, every cell of the row (#6540) | +0.032 | +0.109 | +0 | 12 (4↑ 2↓) | japanese_hr_consultation_application +15.1, table-cell-shading-edges +14.8, master_thesis_learning_agreement +10.0 (+1 more) | turkish_chemistry_course_plan -2.3, turkish_ancient_religions_plan -1.3 | `af94b1313` on `a46af76c7`, 36 d ago |
| #6566 | Menonro | Layout: text in a shape keeps clear of half its outline's width (#6564) | +0.029 | +0.031 | +0 | 37 (18↑ 9↓) | textbox-outline-inset +9.4, shape-outline-dash +8.3, textbox-outline-inset-style +5.8 (+15 more) | text-box-table-autofit-wide -4.0, vml-textbox-fill-color -3.4, vml-textbox-fill-default -3.4 (+6 more) | `d034736ce` on `0b4a2d362`, 6 d ago |
| #12650 | StrajnarFilip | Layout: wrap body text around square-wrapped footer drawings | +0.027 | +0.026 | +1 | 1 (1↑ 0↓) | cyprus_ucits_marketing_registry +32.9 | – | `53abf08ef` on `f36e43689`, today |
| #4065 | jpc7k1 | Layout: a long note referenced on a paragraph's last lines continues below them, as in Word (#3820) | +0.027 | +0.023 | +0 | 2 (1↑ 0↓) | zimbabwe_gold_mining_judgment +32.4 | – | `7fce65fcc` on `9a6d89420`, 46 d ago |
| #12206 | naxvog | Layout: a row split across pages keeps its cells' lines and paragraphs together, as in Word | +0.026 | +0.104 | +0 | 2 (2↑ 0↓) | short-cell-widows-m15-l2-room1-w0-lines +16.2, short-cell-widows-m15-l2-room1-w0-next +16.0 | – | `f3e16c9d0` on `f36e43689`, today |
| #6586 | Menonro | Layout: every part of an at-least row split across pages is at least that tall (#6585) | +0.020 | +0.020 | +0 | 2 (2↑ 0↓) | table-row-split-lines +13.5, master_thesis_learning_agreement +10.4 | – | `21501d8b3` on `a46af76c7`, 36 d ago ⚠ stale: new commits |
| #6646 | Menonro | Layout: the part of an at-least row left on a page lines its cells up within the row's least height (#6645) | +0.020 | +0.020 | +0 | 2 (2↑ 0↓) | table-row-split-lines +13.5, master_thesis_learning_agreement +10.4 | – | `20477ecbc` on `58cc5b81e`, 30 d ago ⚠ stale: new commits |
| #5170 | ro-legal-docx | Layout: ignore trailing spacing after footnote separators | +0.019 | +0.002 | +0 | 1 (1↑ 0↓) | frame-clip-page-break +22.9 | – | `140af517c` on `129230011`, 43 d ago ⚠ stale: new commits |
| #2463 | Nghiathan13 | Layout: a paragraph-anchored floating table that doesn't fit runs on across pages (#2359) | +0.017 | +0.023 | +1 | 4 (1↑ 2↓) | croatian_grant_guidelines +48.0 | pendulum_mechanics_oscillation_lab -25.4, line-anchor-overrides -1.5 | `dcf186c7f` on `129230011`, 43 d ago |
| #2493 | finwarman | Close split table fragments at fitted content | +0.015 | +0.012 | +0 | 15 (5↑ 0↓) | master_thesis_learning_agreement +10.7, table-row-split-lines +2.6, cote_dazur_phd_grants_call +1.4 (+2 more) | – | `a4f4b668b` on `9a6d89420`, 46 d ago ⚠ stale: new commits |
| #10868 | melodysdreamj | Draw text in a missing East Asian, Hebrew or Devanagari font in a face of its kind | +0.013 | +0.004 | +0 | 15 (3↑ 4↓) | tokyo_welfare_infrastructure_briefing +19.3, japanese_hr_consultation_application +1.0, japanese_interlibrary_loan +0.8 | cjk_fullwidth_opener_breaks -2.3, taiwanese_education_fraud_ruling -2.0, styleref-number-only -1.0 (+1 more) | `98c6d4fbe` on `f47410e44`, 17 d ago |
| #6966 | zfgf11 | #6958: use Arial fallback chain for Arabic script when font is missing | +0.012 | +0.005 | +1 | 1 (1↑ 0↓) | arabic_rice_benefits_article +15.2 | – | `23b42dc6d` on `3f4b6100e`, 20 d ago |
| #2834 | finwarman | Keep empty row continuations with their labels | +0.012 | -0.000 | +0 | 1 (1↑ 0↓) | japanese_hr_consultation_application +14.8 | – | `c14375951` on `0b4a2d362`, 6 d ago |
| #2465 | finwarman | Retain minimum heights on split-row continuations | +0.010 | +0.009 | +0 | 2 (2↑ 0↓) | master_thesis_learning_agreement +10.4, table-row-split-lines +1.9 | – | `06741cf45` on `9a6d89420`, 46 d ago |
| #4840 | ro-legal-docx | Layout: continue oversized cantSplit rows across pages | +0.010 | +0.010 | +0 | 2 (2↑ 0↓) | section-first-page-table-moves +6.1, section-first-page-floating-table +6.1 | – | `f770eb1d9` on `a46af76c7`, 36 d ago |
| #6640 | Menonro | Layout: where a page ends inside a table row, the closing border has its room, and a nested row that can't split goes on whole (#6638) | +0.009 | +0.008 | +0 | 3 (2↑ 0↓) | nabl_lab_preassessment_guidelines +10.1, slovak_eu_directive_compliance_table +0.8 | – | `604efc82e` on `5ac7c9664`, 46 d ago ⚠ stale: new commits |
| #6808 | vangel76 | Estimate line height for Persian and Arabic text when a font is missing | +0.008 | +0.003 | +1 | 1 (1↑ 0↓) | arabic_rice_benefits_article +9.7 | – | `2a82589f4` on `12beae406`, 11 d ago ⚠ stale: new commits |
| #10259 | carnogursky | Layout: a continuous section on different paper starts a new page | +0.008 | +0.007 | +1 | 1 (1↑ 0↓) | transition_to_work_deed +9.5 | – | `679e761a8` on `3f4b6100e`, 20 d ago |
| #12210 | kevinj24fr | Fonts: text in Calibri Light drawn in Carlito takes Calibri Light's width | +0.005 | +0.009 | +0 | 2 (2↑ 0↓) | alpharetta_school_governance_council +4.2, usep_handbook +2.0 | – | `3d32dfdf5` on `7b66e8b8c`, 5 d ago |
| #2674 | finwarman | Reserve font math leading in equation line metrics | +0.005 | -0.002 | +0 | 2 (1↑ 1↓) | case221 +8.0 | pendulum_mechanics_oscillation_lab -1.8 | `8812f4d7d` on `0b4a2d362`, 6 d ago |
| #12535 | StrajnarFilip | Layout: set size, bold and italic separately for East Asian text (#12522) | +0.005 | +0.004 | +0 | 5 (2↑ 0↓) | carbon_farming_initiative_rule +2.6, clean_energy_regulator_act +2.5 | – | `e13336138` on `f36e43689`, today |
| #6538 | Menonro | Fonts: a space character the font lacks comes from its installed metric twin (#6513) | +0.005 | +0.004 | +0 | 3 (2↑ 0↓) | victorian_universal_design_policy +3.4, scottish_fundraising_awards_campaign +1.8 | – | `ca2ee3192` on `c48449913`, 40 d ago |
| #2508 | Nghiathan13 | Layout: field results mixing scripts draw each glyph in its own face (#2491) | +0.004 | +0.003 | +0 | 5 (2↑ 1↓) | clean_energy_regulator_act +2.4, carbon_farming_initiative_rule +2.3 | field-result-formatting -0.9 | `0b8fea2f7` on `d6b5b16bb`, 45 d ago |
| #4638 | arcanii | Fonts: Japanese text falls back to a Japanese font, not a Chinese one | +0.003 | +0.003 | +0 | 6 (1↑ 0↓) | taiwanese_education_fraud_ruling +4.0 | – | `074ecd06d` on `58cc5b81e`, 30 d ago |
| #12056 | armandlelong | Render OOXML compound border styles as distinct thick/thin bands (#11670) | +0.003 | -0.000 | +0 | 1 (1↑ 0↓) | paragraph-border-styles +4.0 | – | `3e8690145` on `f36e43689`, today |
| #10716 | Andr1mon | Fonts: substitute missing narrow sans faces and honour fontconfig aliases | +0.003 | -0.282 | -1 | 71 (29↑ 17↓) | classroom_weekly_newsletter +9.7, case105 +9.2, case103 +8.2 (+26 more) | japanese_interlibrary_loan -25.7, indonesian_school_admission_checklist -20.3, leading-picture-image-overflow -10.2 (+14 more) | `82d78ddcf` on `51c346373`, 7 d ago |
| #6509 | Menonro | Layout: a word stays on its line only if it is no more than a thousandth of a point too wide (#6508) | +0.002 | +0.003 | +0 | 4 (2↑ 1↓) | squeeze-threshold-after-space +2.0, lithuanian_public_information_law +1.1 | case61 -0.8 | `4cfe9ffd1` on `a46af76c7`, 36 d ago |
| #6620 | Menonro | Layout: the text after a centre tab stays within its line (#6619) | +0.002 | +0.002 | +0 | 4 (3↑ 1↓) | clean_energy_regulator_act +1.3, western_australia_owner_drivers_act +1.2, wa_child_services_regulations +0.9 | carbon_farming_initiative_rule -1.3 | `4b79e28d8` on `c6c2a816e`, 40 d ago |
| #11411 | pakiat | Tables: turned text needs only its lines' height across an autofit column | +0.002 | +0.001 | +0 | 1 (1↑ 0↓) | japanese_interlibrary_loan +2.1 | – | `2b8b994b4` on `12beae406`, 11 d ago |
| #11701 | voidm4p | Layout: a field result too long for its line wraps inside its column or cell | +0.002 | +0.002 | +0 | 2 (2↑ 0↓) | wa_child_services_regulations +1.5, western_australia_owner_drivers_act +0.6 | – | `aeffae3be` on `f36e43689`, today |
| #2502 | gokalpgecekusu | Layout: a square-wrapped logo in the default header is drawn and pushes the body down | +0.002 | -0.002 | +0 | 3 (1↑ 2↓) | czech_municipal_grant_form +14.4 | swiss_materials_extraction_zone_guidance -10.2, bosch_software_ai_announcement -2.3 | `6b8c13838` on `3f4b6100e`, 20 d ago |
| #2645 | OPUZZLES | #2532: keep imported picture soft edges | +0.002 | +0.003 | +0 | 1 (1↑ 0↓) | case57 +1.9 | – | `ab6f45513` on `f36e43689`, today |
| #3588 | dpkruse | #3585: automatic text is white on dark cell and paragraph shading | +0.001 | +0.000 | +0 | 2 (1↑ 0↓) | radiographer_interventional_job_desc +1.8 | – | `739f2962d` on `d6b5b16bb`, 45 d ago ⚠ stale: new commits |
| #6526 | finwarman | Layout: behind-text objects in table cells paint by z-order | +0.001 | +0.002 | +0 | 1 (1↑ 0↓) | behind-text-layer +1.5 | – | `0ec8f9a60` on `5ac7c9664`, 46 d ago ⚠ stale: new commits |
| #12604 | OPUZZLES | Layout: paint floating tables above paragraph shading (#7728) | +0.001 | +0.001 | +0 | 1 (1↑ 0↓) | page-table-line-reach +1.3 | – | `8368bc3d2` on `f36e43689`, today |
| #7060 | mmazzieri | Layout: a private-use character its font lacks draws that font's missing glyph (#7058, #7059) | +0.001 | +0.000 | +0 | 1 (1↑ 0↓) | wa_child_services_regulations +1.2 | – | `da283a5fd` on `58cc5b81e`, 30 d ago |
| #5630 | kennyfs | Layout: a table in a text frame floats where the frame says | +0.001 | +0.001 | +0 | 1 (1↑ 0↓) | massachusetts_community_sanitation +1.1 | – | `e43415431` on `5ac7c9664`, 46 d ago ⚠ stale: new commits |
| #5166 | ro-legal-docx | Layout: keep headings with following inline tables | +0.001 | +0.000 | +0 | 1 (1↑ 0↓) | wa_child_services_regulations +1.0 | – | `349e546a1` on `a46af76c7`, 36 d ago |
| #7442 | Conanloki | Layout: a drop cap from a Word .docx is the right size (#6875) | +0.001 | +0.000 | +0 | 1 (1↑ 0↓) | torture_test +0.9 | – | `b31146a25` on `0b4a2d362`, 6 d ago |
| #2533 | finwarman | Fit floating text box frames to their content | +0.001 | +0.002 | +0 | 1 (1↑ 0↓) | tab-only-line-own-font +0.8 | – | `8073a9009` on `9a6d89420`, 46 d ago |
| #6622 | Menonro | Layout: the spaces before a justified line's first character don't shrink and give no room for it (#6621) | +0.001 | +0.000 | +0 | 1 (1↑ 0↓) | czech_council_resolutions_2023 +0.7 | – | `fc0439eda` on `5ac7c9664`, 46 d ago |
| #2488 | Nghiathan13 | Layout: keep In Front of Text pictures above later rows and footnotes (#1993) | +0.001 | +0.001 | +0 | 1 (1↑ 0↓) | text-box-story-pictures +0.8 | – | `b1a808a5d` on `f36e43689`, today |
| #12426 | frandavid100 | Layout: a floating object's anchor doesn't start a line | +0.000 | +0.000 | +0 | 1 (0↑ 0↓) | – | – | `7434ae995` on `f36e43689`, today |
| #3462 | midasdf | Layout: hanging punctuation (overflowPunct) and line-start punctuation compression (topLinePunct) | +0.000 | +0.001 | +0 | 2 (0↑ 0↓) | – | – | `fb0b2e28a` on `f36e43689`, today |
| #6506 | Menonro | Layout: a cell spanning columns that fits their preferred widths leaves them alone (#6504) | +0.000 | +0.001 | +0 | 2 (1↑ 0↓) | strategi_pengembangan_information_center_resort +0.7 | – | `eaa6e3f8b` on `0b4a2d362`, 6 d ago |
| #10252 | carnogursky | Layout: a picture-only line takes the paragraph mark's font height | +0.000 | +0.039 | +0 | 1 (0↑ 0↓) | – | – | `d2cbc9226` on `3f4b6100e`, 20 d ago |
| #6575 | Menonro | Layout: percentage cell widths are whole twentieths of the table's own width, whatever the grid says (#6574) | +0.000 | +0.000 | +0 | 1 (0↑ 0↓) | – | – | `3266c0a7e` on `a46af76c7`, 36 d ago |
| #6501 | Menonro | Layout: text in a shape is set in the shape's text rectangle (#6500) | +0.000 | +0.000 | +0 | 1 (0↑ 0↓) | – | – | `afc8ce32e` on `0b4a2d362`, 6 d ago |
| #4507 | vu2jpr | Tables: row heights and a heading-styled section mark match Word | +0.000 | +0.022 | +0 | 7 (1↑ 2↓) | polish_ministry_accessibility_report +2.2 | turkish_chemistry_course_plan -1.0, turkish_ancient_religions_plan -0.9 | `0705b715a` on `a46af76c7`, 36 d ago |
| #5076 | VladimirCeric | #5068: shape text in its run's language, so fonts draw their forms for it (locl) | +0.000 | -0.000 | +0 | 2 (0↑ 0↓) | – | – | `77d4c084d` on `58cc5b81e`, 30 d ago |
| #12382 | codeiou | Layout: stack paragraphs sharing a text frame in a table cell | +0.000 | -0.000 | +0 | 1 (0↑ 0↓) | – | – | `8efe3788c` on `f36e43689`, today |
| #6197 | pakiat | Tables: a nested table wider than its cell is cut off at the cell's edges | +0.000 | -0.000 | +0 | 2 (0↑ 0↓) | – | – | `10b14d25c` on `12beae406`, 11 d ago |
| #6594 | Menonro | Layout: a table row at the top of a page opens with the border of a first row (#6592) | +0.000 | +0.000 | +0 | 1 (0↑ 0↓) | – | – | `f1f0102b9` on `a46af76c7`, 36 d ago ⚠ stale: new commits |
| #12855 | StrajnarFilip | Proofing: use each script’s language within a mixed run (#12852) | +0.000 | +0.000 | +0 | 1 (0↑ 0↓) | – | – | `3a51c350e` on `f36e43689`, today |
| #10636 | StrajnarFilip | Tagged PDF: mark language changes within paragraphs and links | +0.000 | +0.000 | +0 | 1 (0↑ 0↓) | – | – | `f2a949da4` on `848ca3afe`, 20 d ago |
| #4867 | cyfung1031 | Fix multiple line spacing on document grids (fix #4859) | +0.000 | +0.001 | +0 | 1 (0↑ 0↓) | – | – | `1f6fabcd7` on `9a6d89420`, 46 d ago ⚠ stale: new commits |
| #6625 | Menonro | Layout: the space after a text box's last paragraph is part of the box's text (#6624) | +0.000 | +0.000 | +0 | 2 (1↑ 0↓) | case34 +0.5 | – | `637ec141e` on `0b4a2d362`, 6 d ago |
| #12653 | armandlelong | Layout: give empty page to continuous section with titlePg (#12638) | +0.000 | +0.001 | +0 | 2 (1↑ 1↓) | case87 +0.6 | section-first-page-owned-break -0.6 | `e5f8226c5` on `f36e43689`, today |
| #12429 | StrajnarFilip | Layout: use the shape fill for automatic text colour (#4056) | -0.000 | -0.000 | +0 | 1 (0↑ 0↓) | – | – | `71ab1e8d4` on `f36e43689`, today |
| #12556 | frandavid100 | Layout: a floating table taller than a page starts at its vertical offset | -0.000 | +0.000 | +0 | 1 (0↑ 0↓) | – | – | `d571f7480` on `f36e43689`, today |
| #2662 | finwarman | Respect the font minimum height for display operators | -0.000 | -0.001 | +0 | 1 (0↑ 0↓) | – | – | `d4b9c5865` on `0b4a2d362`, 6 d ago |
| #5634 | kennyfs | Layout: turned cell text never makes a row taller, as in Word | -0.000 | +0.001 | +0 | 1 (0↑ 0↓) | – | – | `a224da94d` on `5ac7c9664`, 46 d ago ⚠ stale: new commits |
| #5003 | xiaojunyang0805 | layout: character-grid cells for large text, \*Chars indents in grid cells | -0.000 | -0.000 | +0 | 1 (0↑ 0↓) | – | – | `578c73575` on `f47410e44`, 17 d ago |
| #5005 | xiaojunyang0805 | doc, docx, layout: w:hint="eastAsia" and named East Asian substitutes | -0.000 | -0.000 | +0 | 1 (0↑ 0↓) | – | – | `0d310173c` on `8669e71d5`, 25 d ago ⚠ stale: new commits |
| #5935 | frandavid100 | layout: reserve table footnotes before fitting row fragments | -0.000 | -0.000 | +0 | 1 (0↑ 1↓) | – | croatian_grant_guidelines -0.6 | `a2f4777c5` on `f36e43689`, today |
| #5102 | VoiceLessQ | Text boxes keep a line while its text ends inside the box (#5059) | -0.001 | -0.001 | +0 | 3 (0↑ 1↓) | – | text-box-table-linked -0.9 | `6bdc7fb38` on `0b4a2d362`, 6 d ago |
| #6258 | appyx123 | Fonts: resolve Yu Mincho and Yu Gothic aliases and macOS AssetData (#6237) | -0.001 | -0.000 | +0 | 1 (0↑ 1↓) | – | japanese_medical_consultation_form -1.3 | `c82e61eaf` on `5ac7c9664`, 46 d ago |
| #1486 | dfgodvan | Tables: a page break inside a vertical merge takes the merged cell's text along (#1485) | -0.001 | -0.002 | +0 | 1 (0↑ 1↓) | – | go_math_grade4_guide -1.6 | `1755e1890` on `a46af76c7`, 36 d ago ⚠ stale: new commits |
| #11680 | pakiat | Layout: a nested table's header rows move on whole where a page ends, as in Word | -0.001 | -0.002 | +0 | 1 (0↑ 1↓) | – | case149 -1.8 | `b51a3d0e9` on `51c346373`, 7 d ago |
| #5181 | pakiat | Tables: a percentage-width table from Word 2013 takes its share after its outer borders | -0.002 | -0.002 | +0 | 7 (3↑ 2↓) | traditional_skills_job_form +3.0, czech_wastewater_discharge_permit +1.1, polish_ministry_accessibility_report +0.5 | italian_project_proposal -6.5, japanese_land_development_sign_form -1.2 | `d6a0e1d31` on `12beae406`, 11 d ago |
| #6002 | pakiat | Tables: right-to-left start edges, mode 14 end edges and style parts' inner lines as Word | -0.002 | -0.002 | +0 | 7 (3↑ 2↓) | traditional_skills_job_form +3.0, czech_wastewater_discharge_permit +1.1, polish_ministry_accessibility_report +0.5 | italian_project_proposal -6.5, japanese_land_development_sign_form -1.2 | `1321cc2cc` on `12beae406`, 11 d ago |
| #12399 | StrajnarFilip | Layout: keep spaced guillemets with their text and paired em dashes together (#8502) | -0.002 | -0.002 | +0 | 1 (0↑ 1↓) | – | french -2.7 | `d7cd65921` on `f36e43689`, today |
| #11694 | pakiat | Layout: a header row taller than a page breaks where the page ends, as in Word | -0.003 | -0.002 | +0 | 1 (0↑ 1↓) | – | table-row-split-lines -3.9 | `06391fb69` on `35aba8a4e`, 11 d ago ⚠ stale: new commits |
| #4564 | OPUZZLES | Tables: keep fitting hanging-indent labels at their grid width | -0.004 | -0.003 | +0 | 1 (0↑ 1↓) | – | australian_higher_education_guidelines -4.6 | `ce2d2deb8` on `0b4a2d362`, 6 d ago |
| #12626 | frandavid100 | Layout: an object with text around it stays on the paper | -0.004 | +0.162 | +0 | 5 (2↑ 3↓) | leading-anchor-prefix330-offset80-behind1 +10.1, leading-anchor-prefix330-offset80-behind0 +10.1 | split-picture-prefix300-square -12.4, split-picture-prefix300-tight -12.4, textbox-wrap-beside -0.6 | `6d0a09b7f` on `f36e43689`, today |
| #8166 | enghitalo | Fonts: a missing Arial Nova Cond or Arial Narrow is drawn in a narrow face | -0.010 | +0.007 | -1 | 5 (2↑ 2↓) | renewable_dispatch_committee_agenda +7.5, estonian_community_development_grant +1.4 | indonesian_school_admission_checklist -20.3, nabl_lab_preassessment_guidelines -1.2 | `b76023175` on `12beae406`, 11 d ago |
| #2604 | finwarman | Choose justified breaks by spacing cost | -0.016 | -0.012 | +0 | 5 (2↑ 2↓) | squeeze-lead-space +23.0, squeeze-threshold-after-space +3.9 | czech_village_budget_commentary -43.9, squeeze-keep-slack -2.5 | `4f6ea07aa` on `9a6d89420`, 46 d ago ⚠ stale: new commits |
| #6219 | pakiat | Paragraph defaults: a file without w:pPrDefault gets Word's 8 pt after | -0.017 | -0.009 | +0 | 1 (0↑ 1↓) | – | tabbed_cjk_justify -21.1 | `271c82687` on `f36e43689`, today |
| #11019 | erikkll | Layout: a line of only a picture goes by the paragraph mark's font | -0.020 | +0.013 | +0 | 2 (1↑ 1↓) | picture-mark-leading-mark22-line360-text0 +1.7 | case128 -26.0 | `9c750e3b7` on `f47410e44`, 17 d ago |
| #11016 | erikkll | Layout: a body frame anchored down the page stands where its frame says, across from the margin too | -0.021 | -0.026 | +0 | 1 (0↑ 1↓) | – | case128 -26.0 | `7cdb083e2` on `f47410e44`, 17 d ago |
| #4066 | jpc7k1 | Layout: keep with next splits the kept paragraph on the Mac, its last lines going over (#3850) | -0.029 | -0.024 | +0 | 2 (1↑ 1↓) | uk_commercial_lease_template +1.6 | feminist_voice_dissertation -37.5 | `d85a05224` on `a46af76c7`, 36 d ago |
| #11698 | kevinj24fr | Layout: paragraphs with the same text frame stack in it (#9320) | -0.051 | -0.050 | +0 | 1 (0↑ 1↓) | – | massachusetts_community_sanitation -62.3 | `aab7b3f79` on `51c346373`, 7 d ago |
| #6795 | TheGalitube | Honor preferred cell widths with mismatched table grids | -0.058 | -0.046 | +0 | 34 (5↑ 21↓) | autofit-saved-grid-absolute-plain-address +32.5, autofit-saved-grid-absolute-nested-address +32.2, text-box-table-autofit-wide +16.1 (+2 more) | parish_housing_data_profile -35.5, italian_academic_cv_form -33.2, turkish_journal_article_template -17.7 (+18 more) | `2600ca092` on `58cc5b81e`, 30 d ago |
| #6671 | Menonro | Layout: text set out of its table cell is cut off at the cell's edges (#6670) | -0.088 | +0.026 | +0 | 18 (9↑ 3↓) | cell-label-double-level-center-para-left-text0 +2.1, cell-label-narrow-20-level-center-para-left-text0 +1.7, cell-label-narrow-35-level-center-para-left-text0 +1.6 (+6 more) | case204 -42.5, case210 -42.5, nested-table-picture-width -35.4 | `66f4ab36c` on `c6c2a816e`, 40 d ago |
| #2578 | finwarman | Reserve page-colour clearance in initial header stories | -0.100 | -0.079 | -1 | 2 (0↑ 2↓) | – | traditional_skills_job_form -65.9, czech_village_council_minutes_2025 -55.8 | `850a6ee11` on `58cc5b81e`, 30 d ago |
| #12644 | Valgrav91 | Layout: a list level's num tab tabs the text past its label | -0.151 | -0.124 | -1 | 11 (0↑ 7↓) | – | case97 -62.3, russian_volunteerism_essay -60.2, transition_to_work_deed -49.4 (+4 more) | `0a0aa337e` on `f36e43689`, today |

**Benched, no change on the suite (273):** #1306, #1493, #1563, #1713, #1715, #1753, #2056, #2117, #2120, #2316, #2356, #2384, #2496, #2514, #2655, #2719, #2817, #2869, #3119, #3148, #3185, #3332, #3337, #3472, #3506, #3567, #3604, #3825, #3878, #3996, #4142, #4214, #4260, #4316, #4338, #4339, #4413, #4445, #4493, #4521, #4565, #4571, #4581, #4620, #4656, #4791, #4795, #4797, #4901, #4905, #4932, #5002, #5004, #5006, #5041, #5071, #5153, #5206, #5283, #5302, #5362, #5422, #5451, #5454, #5470, #5483, #5557, #5576, #5695, #5764, #5767, #5789, #5791, #5831, #5891, #5986, #5991, #6092, #6112, #6142, #6171, #6347, #6363, #6399, #6401, #6406, #6422, #6425, #6471, #6485, #6489, #6524, #6545, #6573, #6576, #6580, #6582, #6607, #6611, #6614, #6662, #6665, #6678, #6744, #6796, #6857, #6864, #6991, #7009, #7055, #7061, #7077, #7087, #7105, #7203, #7649, #7831, #7917, #7993, #7996, #8056, #8067, #8114, #8123, #8137, #8162, #8238, #8264, #8297, #8354, #8356, #8603, #8611, #8651, #8653, #8679, #8963, #9532, #9541, #9550, #9556, #9837, #9888, #9952, #10044, #10055, #10095, #10151, #10269, #10335, #10375, #10382, #10426, #10510, #10599, #10645, #10664, #10679, #10743, #10769, #10774, #10838, #10974, #11036, #11143, #11188, #11200, #11232, #11271, #11333, #11391, #11397, #11511, #11518, #11527, #11528, #11556, #11560, #11561, #11563, #11566, #11582, #11584, #11636, #11654, #11684, #11699, #11704, #11723, #11728, #11756, #11770, #11853, #11870, #11876, #11884, #11934, #11973, #11980, #11981, #11987, #11998, #12009, #12020, #12025, #12029, #12033, #12034, #12044, #12047, #12049, #12075, #12092, #12094, #12110, #12151, #12230, #12248, #12255, #12261, #12265, #12301, #12337, #12368, #12415, #12422, #12430, #12432, #12459, #12461, #12467, #12468, #12484, #12485, #12486, #12490, #12491, #12497, #12539, #12546, #12549, #12566, #12571, #12573, #12587, #12591, #12594, #12605, #12619, #12625, #12627, #12628, #12651, #12659, #12668, #12696, #12708, #12734, #12741, #12780, #12784, #12788, #12794, #12817, #12818, #12819, #12820, #12853, #12860, #12863, #12866, #12871, #12872. These may
still be right; the suite just has no document that exercises them.

</details>

## Combined branch

**Every PR with a positive score**: 13 PRs merged into `main` f36e43689 in this order, at these heads (merge commit `91d392e3c`, made in the bench job and not pushed): #12209 `1af55b059`, #12195 `3674d8eb9`, #12201 `1805ce2ee`, #12196 `ac8b863f9`, #5808 `260446428`, #12202 `9c52dd6b3`, #11794 `47caed6b0`, #10259 `679e761a8`, #2674 `8812f4d7d`, #12535 `e13336138`, #10716 `82d78ddcf`, #2645 `ab6f45513`, #12604 `8368bc3d2`. Left out: code conflict with `main`: #1172, #10672, #2463, #2465, #2493, #2502, #2508, #2523, #2533, #3588, #4065, #4638, #4840, #5095, #5166, #5170, #5630, #6497, #6509, #6526, #6538, #6542, #6566, #6571, #6586, #6606, #6620, #6622, #6632, #6640, #6646, #6808, #6966, #7060, #10868, #11411; code conflict with PRs merged before it: #12204, #12199, #12203, #6652, #10671, #12650, #12206, #2834, #12210, #12056, #11701, #7442, #2488; doesn't compile with the PRs merged before it: #12427, #10975.

| | SSIM | Jaccard | Pages matching | Line match |
|---|---|---|---|---|
| `main` f36e43689 | 76.12 | 58.01 | 1187/1220 | 94.1 |
| combined | 79.90 (+3.778) | 64.51 (+6.501) | 1190/1220 (+3) | 94.8 (+0.71) |

The merged PRs' individual SSIM changes add up to +3.646; the difference to the combined +3.778 is where
they overlap or interact. 1114 fixtures change (781↑ 183↓). Regressions over 0.5: indonesian_school_admission_checklist -21.4, case90 -12.9, case88 -12.9, case120 -12.6, case118 -12.4, nested-negative-float-center-anchor -11.5, nested-negative-float-top-anchor -11.5, case119 -11.5 (+175 more).

**The same without #2792**: 13 PRs merged into `main` f36e43689 in this order, at these heads (merge commit `49b0e67cc`, made in the bench job and not pushed): #12209 `1af55b059`, #12195 `3674d8eb9`, #12201 `1805ce2ee`, #12196 `ac8b863f9`, #5808 `260446428`, #12202 `9c52dd6b3`, #11794 `47caed6b0`, #10259 `679e761a8`, #2674 `8812f4d7d`, #12535 `e13336138`, #10716 `82d78ddcf`, #2645 `ab6f45513`, #12604 `8368bc3d2`. Left out: code conflict with `main`: #1172, #10672, #2463, #2465, #2493, #2502, #2508, #2523, #2533, #3588, #4065, #4638, #4840, #5095, #5166, #5170, #5630, #6497, #6509, #6526, #6538, #6542, #6566, #6571, #6586, #6606, #6620, #6622, #6632, #6640, #6646, #6808, #6966, #7060, #10868, #11411; code conflict with PRs merged before it: #12204, #12199, #12203, #6652, #10671, #12650, #12206, #2834, #12210, #12056, #11701, #7442, #2488; doesn't compile with the PRs merged before it: #12427, #10975; left out on purpose: #2792.

| | SSIM | Jaccard | Pages matching | Line match |
|---|---|---|---|---|
| `main` f36e43689 | 76.12 | 58.01 | 1187/1220 | 94.1 |
| combined | 79.90 (+3.778) | 64.51 (+6.501) | 1190/1220 (+3) | 94.8 (+0.71) |

The merged PRs' individual SSIM changes add up to +3.646; the difference to the combined +3.778 is where
they overlap or interact. 1114 fixtures change (781↑ 183↓). Regressions over 0.5: indonesian_school_admission_checklist -21.4, case90 -12.9, case88 -12.9, case120 -12.6, case118 -12.4, nested-negative-float-center-anchor -11.5, nested-negative-float-top-anchor -11.5, case119 -11.5 (+175 more).

## Not benched

- **Code conflicts with `main`** (684 PRs): not rerun until rebased.
- **Change no rendering file** (398): not benched.
- **Doesn't build once merged with `main`:** #12205, #1303, #2512, #3160, #4408, #4645, #5176, #5737, #6361, #6400, #6616.
- **Doesn't build with craft-libs `main`** (builds with the craft-libs versions it pins): #5990.
- **Removed from this list** since they're no longer open: merged #5073, #2860, #3933, #4393, #4474, #4836, #5062, #5494, #5569, #5601, #5616, #5810, #5824, #5880, #5971, #6048, #6085, #6207, #6477, #6507, #6547, #6589, #6658, #6666, #6690, #6695, #6696, #6698, #6703, #6706, #6709, #6714, #6719, #6724, #6725, #6759, #6776, #6785, #6789, #6793, #6818, #6826, #1757, #2345, #2711, #3022, #4219, #4964, #5074, #5096, #5129, #5638, #3198, #4852, #5899, #6144, #6162, #6522, #6704, #6809, #6827, #6828, #6835, #6856, #5852, #5859, #5916, #5919, #6077, #6123, #6160, #6742, #6913, #7179, #2011, #2186, #3228, #3513, #3832, #3834, #3925, #3972, #4055, #4169, #4188, #4436, #4640, #4823, #5505, #5870, #5887, #6523, #6529, #6772, #6876, #6903, #7836, #1259, #2340, #2341, #3089, #3309, #3833, #4321, #4322, #4582, #4614, #4619, #5545, #5546, #5749, #5869, #5888, #5954, #6091, #6114, #6337, #6361, #6446, #6457, #6459, #6519, #6520, #6525, #6528, #6535, #6578, #6581, #6587, #6628, #6634, #6642, #6941, #6943, #6974, #6979, #6980, #6986, #7067, #7068, #7108, #7110, #7177, #7262, #7276, #7608, #7660, #7662, #7725, #7875, #7877, #7880, #7909, #7910, #7911, #7914, #7998, #8003, #8121, #8149, #8260, #8271, #8282, #8283, #8284, #8331, #8333, #9982, #9983, #2552, #3823, #5349, #5439, #5443, #929, #2454, #2709, #3235, #3319, #3559, #4580, #4611, #4621, #4631, #4654, #4856, #4900, #5067, #5134, #5176, #5177, #5200, #5521, #5539, #5574, #5628, #5907, #5979, #6030, #6053, #6302, #6313, #6315, #6336, #6474, #6745, #6921, #6923, #7006, #7261, #8294, #8489, #8491, #8492, #8896, #9033, #9042, #9239, #9252, #9863, #9889, #9890, #9901, #9958, #9959, #9981, #9988, #9992, #10618, #5458, #6003, #3404, #4089, #5159, #6100, #6521, #6737, #6881, #6957, #8627, #8773, #9175, #9310, #9567, #9728, #9946, #10322, #10338, #10349, #10373, #10385, #10400, #10405, #10411, #10413, #10433, #10437, #10438, #10450, #10455, #10477, #10482, #10483, #10484, #10488, #10493, #10497, #10501, #10503, #10514, #10519, #10521, #10523, #10526, #10529, #10530, #10531, #10532, #10533, #10534, #10535, #10536, #10537, #10538, #10539, #10575, #10607, #10624, #10646, #10676, #10681, #10693, #10588, #5455, #5457, #10666, #5293, #6083, #6103, #6937, #7007, #7008, #7766, #8051, #8460, #8686, #8987, #8997, #9578, #9985, #10065, #10147, #10295, #10454, #10515, #10578, #10594, #10597, #10651, #10662, #10667, #10675, #10678, #10700, #10758, #10783, #10807, #10819, #10826, #10862, #10884, #10889, #10959, #10976, #11001, #11002, #11003, #11007, #11021, #11050, #11063, #11070, #4652, #11693, #6470, #6649, #9856, #11608, #11697, #11969, #4635, #3378, #11167, #11267, #11398, #11542, #11771, #11877, #11879, #11906, #11914, #11956, #11971, #11975, #11985, #11986, #11988, #11993, #11999, #12006, #12012, #12016, #12019, #12032, #12036, #12070, #12073, #12074, #12084, #12085, #12088, #12091, #12093, #12095, #4636, #1588, #6084, #6236, #10174, #11758; closed without merging #1791, #5702, #5703, #5723, #3024, #3587, #4460, #5187, #5462, #5665, #5940, #5995, #6218, #6309, #6458, #6527, #6654, #1630, #2063, #2064, #2065, #3764, #5351, #5778, #6081, #6082, #6107, #1528, #1953, #3077, #3960, #3961, #3964, #3980, #3993, #4134, #4183, #4186, #4278, #4688, #4874, #5407, #5670, #5834, #6178, #6813, #7166, #2457, #2468, #4266, #4675, #5274, #5447, #5735, #6170, #6186, #6370, #6381, #6395, #6442, #6487, #6511, #6699, #6701, #6802, #6812, #6814, #6825, #7027, #7030, #7088, #7091, #7093, #7240, #7245, #7254, #7258, #7260, #1432, #3935, #5412, #5427, #5433, #5631, #5850, #5901, #6136, #6902, #6908, #7089, #7925, #8127, #8193, #8300, #1222, #1822, #3253, #3787, #3788, #3789, #3790, #3791, #3792, #3793, #4449, #4456, #4458, #5158, #5345, #5516, #5864, #5872, #5902, #5948, #5950, #5951, #5953, #5968, #5969, #5977, #5980, #6093, #7769, #7774, #7928, #8170, #8822, #8827, #8828, #9281, #9555, #9604, #9877, #9914, #9935, #9936, #9938, #3828, #3829, #5317, #5327, #5463, #6806, #10395, #10397, #10419, #10421, #10422, #10423, #10424, #10425, #3072, #5394, #7884, #10246, #10272, #5682, #6380, #6659, #7918, #7919, #7920, #7921, #8737, #10518, #10576, #11516, #11544, #2953, #8100, #8101, #8105, #9001, #11022, #11846, #801, #1413, #3127, #3222, #4655, #4781, #4786, #4849, #6453, #7732, #10885, #12188; deleted #5325, #2944, #6864, #7087, #7369, #7659.
- **PDF export issues the bench can't see** (it compares rendered pages): file size (#5309), reproducible output
  (#3083, #4300), `/Suspects` in `/MarkInfo` (#3410), tracked-change colours with markup
  (#5232, #5233), the numeral display mode (#4461), embedded objects (#5393), Arabic chart text (#4199),
  Cambria accents on real documents (#4476).

