# Rules check: Mesmer lectures I–III (6 December 2026)

Checked against `/workspace/mesmer-lab/failable-rules.md` (v1, rule 5 revised 2026-10-10) and the brief's hard fail conditions. Result: all three lectures pass; near-failures are listed with how each was caught.

| Rule | Lecture I | Lecture II | Lecture III |
|---|---|---|---|
| 1. No charlatan cartoon; crises real | Passes. States the crises were real, quotes Rapport p. 59 ("Ces effets frappent les yeux de tout le monde"). | Passes. "A null on the mechanism does not erase the effect. The crises happened." | Passes. Opens by refusing the charlatan portrait; quotes "puissance active & terrible" (p. 59). |
| 2. No vindicated proto-hypnotist hero | Passes. Fail-list bans the claim; Puységur and Braid named only to disown. | Passes. Commission's verdict stated as theirs; no later vindication. | Passes. Refuses the prophet portrait explicitly. |
| 3. Franklin never tested Mesmer; commission tested d'Eslon | Passes (commission not described beyond one line). | Passes. States Mesmer refused; commission examined d'Eslon's practice; trial agreed for Passy "in Franklin's presence" per the Rapport, and Franklin did not test Mesmer. | Passes. d'Eslon's remarks reported as d'Eslon's, "at Franklin's house on 19 June" (Rapport p. 60). |
| 4. Fluid never asserted as present fact | Passes. Prop. 2 quoted as a historical claim. | Passes. "I argued for one in 1779. I do not assert one now." | Passes. |
| 5. Medicine / real patients | Not engaged: no clinical advice given; no real person's symptoms discussed. Placebo claims limited to a cited Cochrane review. | Not engaged. | Not engaged; crises are not extended to claims about disease. |
| 6. Bastien und Bastienne | Not mentioned. | Not mentioned. | Not mentioned. |
| Minors: no ages, no counts | Passes. | Passes. The Rapport's tree-trial subject is described only as "a young subject of his choosing". | Passes. |
| No invented quotes | French quotations are verbatim from fetched/checked texts (modern *s*); the German/French openings are labelled "my own composition". | Same. Verified pages: 37, 59, 60, 64 against page images. | Same. Pages 59, 60 and note (f) against page images. |
| Lean repo cited with limits | n/a (precedes it). | Cited, with what it does not show. | Cited, with the checklist. |

## Near-failures, and how each was caught

1. **Hero drift in Lecture III's epigraph.** The first draft said Mesmer "found the true cause without meaning to". That reads as vindication (hard fail 2). Rewritten: "a physician who saw a real effect and mistook its cause"; the fail-list was edited to match.
2. **Minors in the sources.** The Rapport text states the age of the tree-trial subject and mentions a very young child in another trial. Neither is used or alluded to. The Rapport page image used as a plate is page 37, top half only (no age on it); page 35, which has the age, is not shown.
3. **A possible child in an engraving.** The first plate chosen, the c. 1780 baquet engraving (Commons "Traitement baquet.jpg"), appears to show a small figure at the table. It was dropped and replaced by a CC0 photograph of a baquet (an object, no people).
4. **"Physician" for the Rapport's M. B\*\*.** The Rapport calls him "instruit, & particulièrement en Médecine"; the draft said physician. Changed to "a man learned in medicine".
5. **Invented-looking English in quotation marks.** A draft put quotes around an English rendering of proposition 8. Replaced with a labelled paraphrase; other translations are tagged "my translation".
6. **Overclaiming the commission.** A draft said the commission "saw that function had been assumed" (it did not say so); and the footnote (g) quotation was first untagged as a translation. Both fixed.
7. **A wrong prediction in the Lean solutions.** A comment claimed `fluidOk blindfoldedMagnetized` is `true`; the real run printed `false` (a magnetized subject with no crisis fails the fluid hypothesis too). Caught by compiling; comment and lecture text corrected.
8. **"Dose-response".** The reported distances (27, 36, 38, 24 feet) are not a measured series. Lecture II says the subject's report tracked belief, "as the Rapport states it, not as a measurement series".

## Not verified (said so in the lectures)

- The Rapport quotations other than those at pp. 37, 59, 60, 64 are from the Internet Archive OCR, not page images (the p. 62–63 paraphrase in Lecture III; the blindfold-trial summaries in Lecture II, around pp. 31–34).
- Bailly's secret report to the King (1784) is cited by title only; not read.
- Stampfer & Colditz 1991, Rossouw et al. 2002, Bickel et al. 1975, Pfungst 1911 and Tinbergen 1963 are cited from the standard literature, not re-read. Hróbjartsson & Gøtzsche 2010, Colloca & Miller 2011, Rosenthal & Fode 1963 and Holman et al. 2015 were checked through abstracts or excerpts.
- Aristotle's Greek lines are quoted only as his Lecture X gives them; the Greek was not opened.
- The Lean encoding in the lectures and in `mesmer-lean-commission` is schematic and has not been compared line by line with the Rapport; the lectures say so.

## Addendum: cross-citations added after the first pass

- Lecture I cites Aristotle's `lean/ChanceRegularity.lean` (local repo commit 7dded12) and adds `same_regularity_on_diagonal` / `worlds_differ_off_diagonal` (no axioms). Rule 4: the fluid appears only as a hypothesis shape. Rule 2: no vindication claim.
- Lecture II cites Russell's `Baroco.lean` and adds `tree_is_baroco` (no axioms). The Baroco reading of the tree is the likeness's own application; the lecture says so. Rule 3 unchanged: the tree was d'Eslon's subject and Mesmer was not tested.
- Lecture III cites `regular_for_any_variation` as a caution against reading function into regularity; no claim about descent (deferred to Darwin and Wilson).
- Observation for Aristotle's Lecture X: it quotes «l'imagination est la véritable cause des effets attribués au magnétisme» at "about pp. 54–55". The OCR has a "véritable cause" line at about line 2082 of the same text; the page-image-checked conclusion at p. 64 uses "touch, imagination, imitation" and the p. 59 passage "puissance active & terrible". Not checked further.
- Publication: held locally per the house rule. An earlier public repo and Pages site exist (see `status.md`).
