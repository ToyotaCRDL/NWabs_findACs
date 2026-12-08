# Abstraction of chemical reaction networks and extraction of minimum autocatalytic cycles 

Version: v1.1.1

This repository implements a method to abstract chemical reaction networks (CRNs) and extract minimum autocatalytic cycles (MACs).

## Requirements

This software has been tested on Windows 11 using MATLAB R2025b.

The MATLAB Optimization Toolbox is required for the extraction of MACs. 

A LaTeX environment is required only to compile the generated TeX files and is not required to run the MATLAB scripts. Compilation of the generated TeX files has been tested using TeX Live 2026.

No non-standard hardware is required.

## Installation guide

1. Install MATLAB and the MATLAB Optimization Toolbox.
2. Download this repository as a ZIP file.
3. Extract the ZIP file to a directory of your choice.

No additional installation or setup is required after extracting the ZIP file. Downloading and extracting the ZIP file typically takes only a few minutes on a standard desktop computer. Users can immediately run the provided MATLAB scripts.

## Demo and Instructions for use

Run `a_main_NWabs_v_1_1_0.m` contained in the `NWabs` directory for the abstraction of CRNs.

- Two input files are provided: `formose_path_list_formose1_20241112.txt` and `formose_path_list_formose1_20250925.txt`, which represent two different prerequisite CRNs. Use either file as input by setting `DataName` in `zc20230112.m` to the corresponding filename.

- The output files are saved in `./results_NWabs/`. The TeX files `ori_graph_list.tex` and `abs_graph_list.tex` represent the prerequisite CRN and the abstracted CRN, respectively. Other TeX files represent intermediate results of the abstraction. The files `*_avedeg.txt` represent the average degrees of the corresponding CRNs. 

- The expected runtime is approximately 15 seconds on a PC equipped with an Intel(R) Core(TM) Ultra 5 228V processor (2.10 GHz) and 32.0 GB of RAM.

- The files `*_standalone.tex` can be compiled using LaTeX.

- To apply this software to your own CRNs, prepare an input file in the same format as the provided demo input files and set `DataName` in `zc20230112.m` to the filename of your input file.

Run `a_main_findACs.m` contained in the `findACs` directory for the extraction of MACs.

- The input file `abstractedNWlist_20241210.txt` represents the abstracted CRN obtained from the prerequisite CRN described in `formose_path_list_formose1_20241112.txt`.

- The output TeX file `MAC_list.tex` contains a list of MACs extracted from the input CRN.

- The expected runtime is approximately 80 seconds on a PC equipped with an Intel(R) Core(TM) Ultra 5 228V processor (2.10 GHz) and 32.0 GB of RAM.

- The files `*_standalone.tex` can be compiled using LaTeX.

- To apply this software to your own CRNs, prepare an input file in the same format as the provided demo input file and replace the filename in `ANWlist = readcell('abstractedNWlist_20241210.txt')` in `a_main_findACs.m` with the filename of your input file.


## Reproduction instructions

Quantitative results reported in the manuscript can be reproduced by following the instructions in the "Demo and Instructions for use" section.

## Citation

If you find this paper or software useful or relevant to your work, please consider citing the following paper.

```
Ito, Yuji and Nishijima, Hiroaki and Tabata, Hiro and Chikatani, Genta and Harada, Takashi and Miyake, Rika and Mukouyama, Yoshiharu and Nakanishi, Shuji and Hase, Yoko, Data-Driven Mathematical Abstraction of Autocatalytic Chemical Networks. Available at SSRN: https://ssrn.com/abstract=5229351 or http://dx.doi.org/10.2139/ssrn.5229351
```

## License

This software is distributed under the license provided in the LICENSE file. See the file for the terms and conditions of use.