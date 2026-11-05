VERDICT: FIX

# QA review: mendeley_vmg9jp4hgc (snapshot f6c1e2a18b, reader nirskit_mat)

## Summary
160 NIRS-KIT `nirs_data` files (oxyData/dxyData, fs 37.04 Hz) were converted exactly (HbO/HbR, data/time equal).
But each file became its own subject (160 subjects), while the file names encode 40 participants x 4 recordings
(`<A|B><nn><k>1.mat`; census participants 40). The paired `<A|B><nn><k>0.mat` files hold per-recording channel MNI
positions (preproc_info.ch_MNI_mm) and are silently not converted, and the README uses an unconfirmed paper on a
different 5-subject study for wavelengths and participant text. Subject/run is a config fix.

## Findings

### P1-1 Subject grouping wrong: 160 subjects instead of 40
- Evidence: participants.tsv lists sub-A0111, sub-A0121, sub-A0131, sub-A0141, … (160 rows); conversion_report
  `subject rules {'auto:folder': 160}` (flat release, folder = file stem). Census row: participants 40. Census record
  paths: 160 signal files `[AB]\d{2}\d1.mat`; first 3 characters give exactly 40 codes (A01-A20, B21-B40), each with 4
  recordings (digit 4 = 1,2,3,4; A05 has 1,2,3,5).
- Fix (config): `subject_regex` `([AB]\d{2})\d1\.mat$` (labels like A01 match SAFE_LABEL and are kept),
  `run_regex` `[AB]\d{2}(\d)1\.mat$`, `subjects_expected` 40. Tested on all 160 census paths: 40 subjects x 4.
  A/B prefix splits 20/20 (likely the crossover order); add it as `group_regex` `/?([AB])\d{4}\.mat$` only with the
  meaning left as "source code prefix A/B" (meaning not documented in the packet).

### P1-2 README/probe metadata drawn from an unconfirmed paper on a different sample
- Evidence: README "Candidate paper (census link probable, not confirmed): doi:10.1002/brb3.1788 (There is No
  test-retest reliability … )"; that paper text reports five subjects, quoted twice under Participants, while this
  release has 40 participants (census) and a different title (video-game crossover). The SNIRF probe wavelengths
  [780, 805, 830] nm are taken from that paper (reader note "from paper: … PMC7559614"); data are HbO/HbR only.
- Fix: do not use an unconfirmed paper for probe metadata or participant text. Config: `paper_doi` null / drop, or a
  `participants_note` that states 40 participants from the census only; omit wavelengths (or keep them only with a
  confirmed paper link). Remove the duplicated quote.

### P2-1 Channel MNI positions in the release are not converted and not mentioned
- Evidence: A0110.mat (one `*0.mat` per recording, 160 files) holds `preproc_info.ch_MNI_mm` (4x24, MNI mm per
  channel, registration 'standalone') and `rend_ch_pos`. README says "none stored in the source files" (false) and
  "Other files … {'mat': 320}" (the count is the whole release, 160 of which were converted).
- Fix: README must say channel (not optode) MNI positions exist in the `*0.mat` files and are not converted (BIDS
  optodes.tsv needs optode positions); a `not_converted_note` in the config. Fix the "other files" count (code).

### P2-2 Task label `unknown`
- The title gives robotic passive hand movement with/without video game; the meaning of runs 1-4 (condition x
  session) is not in the packet. Set `task` "rphm" (robotic passive hand movement) or keep unknown, and state in
  `events_note` that the release carries no event markers and run index meanings are not documented.

### P3-1 tHbData omitted silently
- Source has `tHbData` (= oxy + dxy within 1e-6). Not converted (reader maps totalData only). Fine as derived, but say
  so in the README notes. The generic text "HbT as MISC" does not apply here.

### P3-2 Generic table text in README Conversion section
- "Event codes from the marker column became stim groups" — there is no marker column. Code: make the paragraph
  reader-specific.

## Checks performed
- Packet, config, select_recordings/CENSUS_WHY filter (convert.py:70-116), Labeler/subject choice.
- Census record (320 .mat: 160 `nirs_data.oxyData`, 160 `preproc_info…`), regex tests on all 160 signal paths.
- Source files A0111.mat (nirs_data fields, tHb check) and A0110.mat (preproc_info fields, ch_MNI_mm) read-only.
- dataset_description: CC-BY-4.0 SPDX, single author (repository), DOI links, GeneratedBy, SourceDatasets OK.
- Privacy: subject codes are lab codes (letter + digits), no dates in names; gate privacy 0 findings.

## Not covered
- Whether A05 run 5 is a naming slip for run 4; meaning of the 4 recordings; MNE load (coordinator).

## NEEDS_CODE
1. Optional: read `ch_MNI_mm` from the sibling `*0.mat` into a channel-position note/derivative (not optodes).
2. dataset_text.py: "other files" count must exclude converted files; reader-specific conversion paragraph.

## PROPOSED_CONFIG
```json
{
  "reader": "nirskit_mat",
  "include_regex": "(?i)(^|/)[AB]\\d{3}1\\.mat$",
  "subject_regex": "([AB]\\d{2})\\d1\\.mat$",
  "run_regex": "[AB]\\d{2}(\\d)1\\.mat$",
  "group_regex": "([AB])\\d{4}\\.mat$",
  "subjects_expected": 40,
  "subjects_evidence": "census participants 40; file names <A|B><2-digit subject><recording digit>1.mat give 40 codes x 4 recordings",
  "paper_doi": null,
  "participants_note": ["40 participants (census record of the release). The file-name prefix A/B (20 each) is kept as group; its meaning is not documented in the release metadata."],
  "events_note": "The signal files carry no event markers; the meaning of recordings 1-4 per participant is not documented in the release metadata.",
  "not_converted_note": "Not converted: the 160 companion files <code>0.mat (NIRS-KIT preproc_info with per-channel MNI coordinates, ch_MNI_mm, and rendering data) and tHbData (sum of HbO and HbR) in the signal files."
}
```
