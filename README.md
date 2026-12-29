[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000836-blue)](https://doi.org/10.82901/nemar.nm000836)

# Test-retest reliability of brain activation induced by robotic passive hand movement synchronized with a Video game: A randomized crossover functional NIRS study

This derivative BIDS-NIRS dataset contains the released oxygenated and deoxygenated haemoglobin concentration changes converted to SNIRF. Values were not filtered, resampled, cropped, or rescaled. The source release is licensed CC-BY-4.0.

## Source

Mendeley Data, version 1: https://data.mendeley.com/datasets/vmg9jp4hgc (DOI 10.17632/vmg9jp4hgc). The original MATLAB files are not included here and remain available from that record.

## Census

- Subjects: exactly 40 (`sub-A01`–`sub-A20` and `sub-B21`–`sub-B40`), matching `participants.tsv`.
- Sessions: none; no `ses-*` directories or session entities are present.
- Recordings: exactly 160 SNIRF files, four runs for each subject except `sub-A05` (runs 1, 2, 3, and 5), with the run inventory represented by the matching sidecars and `channels.tsv` files on disk.
- Channel counts: every one of the 160 recordings has exactly 48 BIDS `NIRSCWAMPLITUDE` channels: 24 HbO (`NIRSCWHBO`) plus 24 HbR (`NIRSCWHBR`). Thus the per-recording `channel_counts` value is `48` for all 160 recordings.
- Sampling rates: 159 recordings have `sampling_rates_hz` value `37.037`; the exception is `sub-A06/nirs/sub-A06_task-unknown_run-2_nirs.snirf` with value `7.4074`. These are the values in all 160 recording sidecars.
- Tasks: `unknown` for every recording. Events: none.

## Participants, groups and runs

`participants.tsv` contains all 40 BIDS subjects and their source group. Subject labels are the group letter and subject number used in the source file names.

The source record describes a crossover design with four sessions. The run number is the session digit of the source file name:

- Group A: runs 1 and 2 are robotic passive hand movement with the video game (Period 1); runs 3 and 4 are robotic passive hand movement alone (Period 2).
- Group B: runs 1 and 2 are robotic passive hand movement alone (Period 1); runs 3 and 4 are robotic passive hand movement with the video game (Period 2).
- `sub-A05` run 5 comes from the source file `A0551.mat`. The record does not define a session 5, and the companion coordinate file for that subject is numbered session 4, so this may be a file-name error in the source. The number was kept as released.

The task label in the file names is `unknown`; use the list above for the condition.

## Directory layout

The following layout matches the files present in this repository:

```text
LICENSE
README
CHANGES
dataset_description.json
participants.tsv
participants.json
code/
  README, conversion/, pipeline/, processing/, qc/, review/, facts.json, summary.json
derivatives/neuralreport/
  README.md, dataset_description.json, report.html, summary.json
sub-*/nirs/
  *_coordsystem.json, *_optodes.tsv
  *_channels.tsv, *_nirs.json, *_nirs.snirf
```

Each `sub-*/nirs/` directory contains the subject's coordinate and optode files plus the recording triplets (`channels.tsv`, `nirs.json`, `nirs.snirf`) listed by the census above. No `ses-*` tree is present.

## Citation and licence

Please cite Bae, Sungjin; Park, Jincheol; Lim, Yong Seob; Chang, Pyung-Hun, the original data release at https://doi.org/10.17632/vmg9jp4hgc, and this NEMAR deposit. The source and this repository are distributed under CC-BY-4.0; see `LICENSE`.

## Conversion notes

The source files contain HbO, HbR, and HbT-related values. This conversion retains the released HbO and HbR values as 48 processed channels per recording. The release also has 160 companion MATLAB files with 3D coordinates; these were not converted, so optode positions are missing here.

## Ethics

The related open-access publication (Bae, Lee, and Chang, 2020, *Brain and Behavior*, DOI `10.1002/brb3.1788`, `PMC7559614`) states:

> "Before the experiment, all subjects were fully informed about the purpose of the research and provided written, informed consent. This study was approved by the Institutional Review Board of Daegu Gyeongbuk Institute of Science and Technology."
