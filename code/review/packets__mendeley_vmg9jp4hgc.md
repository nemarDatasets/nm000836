# Review packet: mendeley_vmg9jp4hgc

- cid: mendeley:vmg9jp4hgc | family: table | census format: generic:mat | device: unknown | licence: CC-BY-4.0 | census hours 7.94 | census participants 40
- BIDS tree: <PATH_TO_DATA>/ceph/groups/sdp190/dataset-maintainer/BIDS-NIRS-converter-20261104<PATH_TO_DATA>/workspace/mendeley_vmg9jp4hgc/bids
- converter snapshot: <PATH_TO_DATA>/ceph/groups/sdp190/dataset-maintainer/BIDS-NIRS-converter-20261104/code/ca02b73ce3/scripts/fnirs_bids (commit ca02b73ce3)
- dataset config: <PATH_TO_DATA>/ceph/groups/sdp190/dataset-maintainer/BIDS-NIRS-converter-20261104/code/ca02b73ce3/scripts/fnirs_bids/configs/mendeley_vmg9jp4hgc.json

## Gate report
```json
{
 "id": "mendeley_vmg9jp4hgc",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 3722,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 3200,
   "warning:JSON_KEY_RECOMMENDED": 361,
   "warning:EVENTS_TSV_MISSING": 160,
   "warning:TOO_FEW_AUTHORS": 1
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 160,
  "ok": 160,
  "data_exact": 160,
  "n_times_ok": 160,
  "time_equal": 160,
  "mne_ok": 0
 },
 "events": {
  "expected": 0,
  "tsv": 0,
  "src_stim_rows": 0,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0,
  "onsets_beyond_recording": 0,
  "onset_unparsable": 0
 },
 "warnings": [
  "task label unknown"
 ],
 "privacy": {
  "n_files": 565,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 565,
 "bytes": 302908022,
 "subjects": 40,
 "hours": 5.336,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format table; formats seen {'table': 160, 'duplicates_by_fingerprint': 0}; selected 160; ok 160; fail 0; subjects 40 (census measured unknown); hours 5.336; subject rules {'regex': 160}
- errors: 0
- first and last recordings (of 160):
  - {"bids": "sub-A01/nirs/sub-A01_task-unknown_run-1_nirs.snirf", "n_times_src": 4448, "n_times_out": 4448, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 37.037, "duration_s": 120.096, "pos_dim": 0, "mne_ok": false, "notes": ["NIRS-KIT-style MATLAB struct (v5); fs from variable fs; source/detector indices are channel numbers"], "types": {"NIRSCWHBO": 24, "NIRSCWHBR": 24}}
  - {"bids": "sub-A01/nirs/sub-A01_task-unknown_run-2_nirs.snirf", "n_times_src": 4446, "n_times_out": 4446, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 37.037, "duration_s": 120.042, "pos_dim": 0, "mne_ok": false, "notes": ["NIRS-KIT-style MATLAB struct (v5); fs from variable fs; source/detector indices are channel numbers"], "types": {"NIRSCWHBO": 24, "NIRSCWHBR": 24}}
  - {"bids": "sub-A01/nirs/sub-A01_task-unknown_run-3_nirs.snirf", "n_times_src": 4449, "n_times_out": 4449, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 37.037, "duration_s": 120.123, "pos_dim": 0, "mne_ok": false, "notes": ["NIRS-KIT-style MATLAB struct (v5); fs from variable fs; source/detector indices are channel numbers"], "types": {"NIRSCWHBO": 24, "NIRSCWHBR": 24}}
  - {"bids": "sub-B40/nirs/sub-B40_task-unknown_run-3_nirs.snirf", "n_times_src": 4449, "n_times_out": 4449, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 37.037, "duration_s": 120.123, "pos_dim": 0, "mne_ok": false, "notes": ["NIRS-KIT-style MATLAB struct (v5); fs from variable fs; source/detector indices are channel numbers"], "types": {"NIRSCWHBO": 24, "NIRSCWHBR": 24}}
  - {"bids": "sub-B40/nirs/sub-B40_task-unknown_run-4_nirs.snirf", "n_times_src": 4446, "n_times_out": 4446, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 37.037, "duration_s": 120.042, "pos_dim": 0, "mne_ok": false, "notes": ["NIRS-KIT-style MATLAB struct (v5); fs from variable fs; source/detector indices are channel numbers"], "types": {"NIRSCWHBO": 24, "NIRSCWHBR": 24}}
- aggregates over recordings: {'data_exact': 160, 'time_equal': 160, 'mne_ok': 0, 'optodes_differ_from_first_run': 0, 'pos_dim_0': 160, 'events_from_reader_stim': 160}

## Tree (top level + first subject; tree total 565 files)
- .bidsignore
- .git
- .gitignore
- .nemar
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-A01
- sub-A02
- sub-A03
- sub-A04
- sub-A05
- sub-A06
- sub-A07
- sub-A08
- sub-A09
- sub-A10
- sub-A11
- sub-A12
- sub-A13
- sub-A14
- sub-A15
- sub-A16

## dataset_description.json
```
{
  "Name": "Test-retest reliability of brain activation induced by robotic passive hand movement synchronized with a Video game: A randomized crossover functional NIRS study",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Bae, Sungjin"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.17632/vmg9jp4hgc",
    "https://data.mendeley.com/datasets/vmg9jp4hgc"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "ca02b73ce3",
      "CodeURL": "https://github.com/brucontributor/ieeg-discovery-agent/tree/BIDS-NIRS-converter/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.17632/vmg9jp4hgc",
      "URL": "https://data.mendeley.com/datasets/vmg9jp4hgc"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release (see SourceDatasets)."
}

```
## participants.tsv
```
participant_id	group
sub-A01	A
sub-A02	A
sub-A03	A
sub-A04	A
sub-A05	A
sub-A06	A
sub-A07	A
sub-A08	A
sub-A09	A
sub-A10	A
sub-A11	A
sub-A12	A
sub-A13	A
sub-A14	A
sub-A15	A
sub-A16	A
sub-A17	A
sub-A18	A
sub-A19	A
sub-A20	A
sub-B21	B
sub-B22	B
sub-B23	B
sub-B24	B
sub-B25	B
sub-B26	B
sub-B27	B
sub-B28	B
sub-B29	B
sub-B30	B
sub-B31	B
sub-B32	B
sub-B33	B
sub-B34	B
sub-B35	B
sub-B36	B
sub-B37	B
sub-B38	B
sub-B39	B
sub-B40	B

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  },
  "group": {
    "Description": "Group as given in the source"
  }
}

```
## README
```
# Test-retest reliability of brain activation induced by robotic passive hand movement synchronized with a Video game: A randomized crossover functional NIRS study

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

Test-retest reliability (TRR) of brain activation, the likelihood that a certain brain area is repeatedly activated, is deeply related to brain plasticity, the basic paradigm of rehabilitation. In this study, we opted for a video game (VG) to promote TRR of robotic passive hand movement (RPHM), [...]

## Source

- Repository: mendeley (mendeley:vmg9jp4hgc)
- Dataset DOI: https://doi.org/10.17632/vmg9jp4hgc
- URL: https://data.mendeley.com/datasets/vmg9jp4hgc
- Creators (repository metadata): Bae, Sungjin
- Publication year: 2021
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)

## Contents of this copy

- Recordings converted: 160 of 160 selected (table files in the release); subjects: 40; total duration: 5.336 h.
- fNIRS recording files found by the census, by format: {'table': 160}. Only the table files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'mat': 160}. They stay available from the source repository.
- Not converted: the 160 companion files <code>0.mat (NIRS-KIT preproc_info with per-channel MNI coordinates, ch_MNI_mm, and rendering data) and tHbData (sum of HbO and HbR) in the signal files.
- Tasks (BIDS task labels): unknown.
- Signal type (census): Hb concentration (table names/headers).
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWHBO': 3840, 'NIRSCWHBR': 3840}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 40 converted subjects. Columns group come from the source participants.tsv or the recording file headers (40 subjects).
- 40 participants (census record of the release). The file-name prefix A/B (20 each) is kept as group; its meaning is not documented in the release metadata.

## Conversion

- NIRS-KIT-style MATLAB structs were written to SNIRF 1.1. Hemoglobin columns became processed channels (SNIRF dataType 99999 with dataTypeLabel HbO/HbR; BIDS types NIRSCWHBO/NIRSCWHBR); values are unchanged. The tables carry no probe pair list, so source/detector indices are the channel numbers of the export (S<k>_D<k>), not optode identities; no positions are stored (optodes n/a).
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 0 of 160 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.
- Notes from the readers: NIRS-KIT-style MATLAB struct (v5); fs from variable fs; source/detector indices are channel numbers.

## Known issues

- 160 of 160 converted files do not open with mne.io.read_raw_snirf (MNE-Python): the SNIRF files carry no probe wavelengths and mne.io.read_raw_snirf needs at least two (the BIDS validator accepts them).
- The release does not state the unit of the HbO/HbR values: channels.tsv gives units n/a and the values are stored as released (their magnitudes alone do not identify the unit).

## Optode positions

- The converted recording files carry no optode positions. Probe layouts or positions kept in other files of the release (for example probeInfo.mat or layout files) are not converted; optodes.tsv lists the optodes with n/a coordinates.
- Census position class: (e) none.

## Events

- 0 events over all runs.
- The converted files carry no events. The signal files carry no event markers; the meaning of recordings 1-4 per participant is not documented in the release metadata.

## Known gaps

- no associated paper identified.


```
## sample sub-A01/nirs/sub-A01_task-unknown_run-1_nirs.json
```
{
  "TaskName": "unknown",
  "SamplingFrequency": 37.037,
  "NIRSChannelCount": 48,
  "NIRSSourceOptodeCount": 24,
  "NIRSDetectorOptodeCount": 24,
  "RecordingDuration": 120.096,
  "RecordingType": "continuous"
}

```
## sample sub-A01/nirs/sub-A01_task-unknown_run-1_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 hbo	NIRSCWHBO	S1	D1	n/a	n/a	good
S1_D1 hbr	NIRSCWHBR	S1	D1	n/a	n/a	good
S2_D2 hbo	NIRSCWHBO	S2	D2	n/a	n/a	good
S2_D2 hbr	NIRSCWHBR	S2	D2	n/a	n/a	good
S3_D3 hbo	NIRSCWHBO	S3	D3	n/a	n/a	good
S3_D3 hbr	NIRSCWHBR	S3	D3	n/a	n/a	good
S4_D4 hbo	NIRSCWHBO	S4	D4	n/a	n/a	good
S4_D4 hbr	NIRSCWHBR	S4	D4	n/a	n/a	good
S5_D5 hbo	NIRSCWHBO	S5	D5	n/a	n/a	good
S5_D5 hbr	NIRSCWHBR	S5	D5	n/a	n/a	good
S6_D6 hbo	NIRSCWHBO	S6	D6	n/a	n/a	good
S6_D6 hbr	NIRSCWHBR	S6	D6	n/a	n/a	good
S7_D7 hbo	NIRSCWHBO	S7	D7	n/a	n/a	good
S7_D7 hbr	NIRSCWHBR	S7	D7	n/a	n/a	good
S8_D8 hbo	NIRSCWHBO	S8	D8	n/a	n/a	good
S8_D8 hbr	NIRSCWHBR	S8	D8	n/a	n/a	good
S9_D9 hbo	NIRSCWHBO	S9	D9	n/a	n/a	good
S9_D9 hbr	NIRSCWHBR	S9	D9	n/a	n/a	good
S10_D10 hbo	NIRSCWHBO	S10	D10	n/a	n/a	good
S10_D10 hbr	NIRSCWHBR	S10	D10	n/a	n/a	good
S11_D11 hbo	NIRSCWHBO	S11	D11	n/a	n/a	good
S11_D11 hbr	NIRSCWHBR	S11	D11	n/a	n/a	good
S12_D12 hbo	NIRSCWHBO	S12	D12	n/a	n/a	good
S12_D12 hbr	NIRSCWHBR	S12	D12	n/a	n/a	good
S13_D13 hbo	NIRSCWHBO	S13	D13	n/a	n/a	good
S13_D13 hbr	NIRSCWHBR	S13	D13	n/a	n/a	good
S14_D14 hbo	NIRSCWHBO	S14	D14	n/a	n/a	good
S14_D14 hbr	NIRSCWHBR	S14	D14	n/a	n/a	good
S15_D15 hbo	NIRSCWHBO	S15	D15	n/a	n/a	good
S15_D15 hbr	NIRSCWHBR	S15	D15	n/a	n/a	good
S16_D16 hbo	NIRSCWHBO	S16	D16	n/a	n/a	good
S16_D16 hbr	NIRSCWHBR	S16	D16	n/a	n/a	good
S17_D17 hbo	NIRSCWHBO	S17	D17	n/a	n/a	good
S17_D17 hbr	NIRSCWHBR	S17	D17	n/a	n/a	good
S18_D18 hbo	NIRSCWHBO	S18	D18	n/a	n/a	good
S18_D18 h
```
## sample sub-A01/nirs/sub-A01_task-unknown_run-1_events.tsv
```

```
## sample sub-A01/nirs/sub-A01_optodes.tsv
```
name	type	x	y	z	template_x	template_y	template_z
S1	source	n/a	n/a	n/a	n/a	n/a	n/a
S2	source	n/a	n/a	n/a	n/a	n/a	n/a
S3	source	n/a	n/a	n/a	n/a	n/a	n/a
S4	source	n/a	n/a	n/a	n/a	n/a	n/a
S5	source	n/a	n/a	n/a	n/a	n/a	n/a
S6	source	n/a	n/a	n/a	n/a	n/a	n/a
S7	source	n/a	n/a	n/a	n/a	n/a	n/a
S8	source	n/a	n/a	n/a	n/a	n/a	n/a
S9	source	n/a	n/a	n/a	n/a	n/a	n/a
S10	source	n/a	n/a	n/a	n/a	n/a	n/a
S11	source	n/a	n/a	n/a	n/a	n/a	n/a
S12	source	n/a	n/a	n/a	n/a	n/a	n/a
S13	source	n/a	n/a	n/a	n/a	n/a	n/a
S14	source	n/a	n/a	n/a	n/a	n/a	n/a
S15	source	n/a	n/a	n/a	n/a	n/a	n/a
S16	source	n/a	n/a	n/a	n/a	n/a	n/a
S17	source	n/a	n/a	n/a	n/a	n/a	n/a
S18	source	n/a	n/a	n/a	n/a	n/a	n/a
S19	source	n/a	n/a	n/a	n/a	n/a	n/a
S20	source	n/a	n/a	n/a	n/a	n/a	n/a
S21	source	n/a	n/a	n/a	n/a	n/a	n/a
S22	source	n/a	n/a	n/a	n/a	n/a	n/a
S23	source	n/a	n/a	n/a	n/a	n/a	n/a
S24	source	n/a	n/a	n/a	n/a	n/a	n/a
D1	detector	n/a	n/a	n/a	n/a	n/a	n/a
D2	detector	n/a	n/a	n/a	n/a	n/a	n/a
D3	detector	n/a	n/a	n/a	n/a	n/a	n/a
D4	detector	n/a	n/a	n/a	n/a	n/a	n/a
D5	detector	n/a	n/a	n/a	n/a	n/a	n/a
D6	detector	n/a	n/a	n/a	n/a	n/a	n/a
D7	detector	n/a	n/a	n/a	n/a	n/a	n/a
D8	detector	n/a	n/a	n/a	n/a	n/a	n/a
D9	detector	n/a	n/a	n/a	n/a	n/a	n/a
D10	detector	n/a	n/a	n/a	n/a	n/a	n/a
D11	detector	n/a	n/a	n/a	n/a	n/a	n/a
D12	detector	n/a	n/a	n/a	n/a	n/a	n/a
D13	detector	n/a	n/a	n/a	n/a	n/a	n/a
D14	detector	n/a	n/a	n/a	n/a	n/a	n/a
D15	detector	n/a	n/a	n/a	n/a	n/a	n/a
D16	detector	n/a	n/a	n/a	n/a	n/a	n/a
D17	detector	n/a	n/a	n/a	n/a	n/a	n/a

```
## sample sub-A01/nirs/sub-A01_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "n/a",
  "NIRSCoordinateSystemDescription": "The source file stores no optode positions; optodes.tsv coordinates are n/a."
}

```
