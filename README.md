# RAS: An open-source MATLAB framework for surface topography and roughness multiscale analysis

![Surface Topography Workflow with RAS](images/abrasion_RAS_workflow.png)

[![MATLAB](https://img.shields.io/badge/MATLAB-R2023a%2B-blue.svg)](https://www.mathworks.com/)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://www.apache.org/licenses/LICENSE-2.0)
[![Windows](https://img.shields.io/badge/Windows-0078D6?style=flat&logo=windows&logoColor=white)](https://github.com/roughscience/RAS)
[![macOS](https://img.shields.io/badge/macOS-000000?style=flat&logo=apple&logoColor=white)](https://github.com/roughscience/RAS)
[![Linux](https://img.shields.io/badge/Linux-FCC624?style=flat&logo=linux&logoColor=black)](https://github.com/roughscience/RAS)

**RAS** (stands for **Roughness Analysis System**) is an object-oriented MATLAB framework for the analysis of surface topography.

Surface topography is an ever growing research and engineering field, but lacks a dedicated framework for roughness multiscale analysis. Often, in-house codes are rebuilt entirely, rewriting complex math operations and software architecture. **RAS** solves these problems by providing a vectorized MATLAB framework so that researchers and engineers focus on science, instead of software implementation.

**RAS** can help you with hot topics, such as **tribological wear**, **materials science**, **measurement uncertainties** and **additive manufacturing**. But also, with emerging topics such as the study of **art pieces**. **RAS** gives you the roughness analysis **framework that turns surface data into meaningful physical insights**.

## Key features

- **Core classes**: `Surface`, `Profile` and `Reflectance` to analyze surface topography efficiently.
- **Data compatibility**: **RAS** can read `.pro`/`.sur` files (Digital Surf), `.opd` files (Bruker), `.al3d` files (Bruker Alicona), `.dat` files (Zygo), `.plu`/`.plux` files (Sensofar),`.vk3`/`.vk4`/`.vk6`/`.vk7` files (Keyence), `.sdf` files (ISO 25178-71), `.x3p` files (OpenGPS) and much more.
- **ISO standards**: Compute roughness parameters from **ISO 25178** (surface) and **ISO 21920** (profile).
- **Fight the Parameter Rash**: Determine the relevant parameters for your analysis with the `RelevancyAnalyzer` class.
- **Multiscale analysis**: Perform roughness multiscale analysis with a simple workflow.
- **Batch**: Use the `Batch` class to perform calculations with **RAS** or control MountainsMap (Digital Surf) batch with the `Mountains` class.
- **Studiable algebra**: Mathematical operators can be directly applied on the core classes.
- **Turn your simulation into real life**: Simulate and optimize parameterizable surfaces with the `SurfaceGenerator` class, export them in a .stl file and make them real with additive manufacturing or femtosecond laser.
- **Publication-grade plots**: **RAS** produces high-quality interactive figures suitable for reports and research publications.
- **First-class extensibility**: Build your own algorithms with **RAS** or create your custom studiable by inheriting the `Studiable3D` class or the `Studiable2D` class, such as thermal maps or force curves, and be instantly compatible with all **RAS** workflow tools.
- **Modern MATLAB features**: **RAS** uses `OOP` classes, method chaining, argument validation with the `arguments` block and the `class-based unit test framework`.

## Requirements

The **RAS** framework requires the following MATLAB products:
- **MATLAB R2023a or newer**
- **Curve Fitting Toolbox**
- **Image Processing Toolbox**
- **Parallel Computing Toolbox**
- **Statistics and Machine Learning Toolbox**

## Getting Started

**RAS** adopts a simple workflow for the analysis of surface topography:
1. Import
2. Clean
3. Analyze
4. Visualize

Here is a simple example to get started with RAS:

```matlab

% Import data
filename = fullfile("toolbox", "examples", "data", "PEEK_0080.sur");
S = Surface(filename);

% Clean data
S = S.removeForm(3).fill().removeForm(3);

% Analyze data
parameters = S.fieldParameters();

% Visualize data
figure;
S.plot();

```

To learn how to use the **RAS** framework, see also: 
- the Getting Started Live Script: [GettingStarted.mlx](https://github.com/roughscience/RAS/tree/master/toolbox/doc)
- The example Live Scripts: [RAS examples](https://github.com/roughscience/RAS/tree/master/toolbox/examples)

## Installation

`Option 1`: Installation from MATLAB Central File Exchange (Recommended)
1. Download the latest `RAS.mltbx` file from the File Exchange page.
2. Double-click the file in MATLAB to install **RAS** on your computer or enter in MATLAB command line:
```matlab

agreeToLicense = true;
matlab.addons.toolbox.installToolbox("RAS.mltbx", agreeToLicense);

```

`Option 2`: Installation from GitHub
1. Download the latest `RAS.mltbx` file from the Releases page on GitHub.
2. Double-click the file in MATLAB to install **RAS** on your computer or enter in MATLAB command line:
```matlab

agreeToLicense = true;
matlab.addons.toolbox.installToolbox("RAS.mltbx", agreeToLicense);

```

`Option 3`: Clone the GitHub repository
1. Clone the repository by entering the following command in a terminal (MacOs, Linux) or CMD Prompt (Windows):
```
git clone https://github.com/roughscience/RAS.git
```
2. Add the `RAS` folder and its subfolders to your MATLAB path.

## Data compatibility

The following file formats are compatible with the **RAS framework**, including data measured with common profilometers, such as interferometers, confocal microscopes, focus variation microscopes, tactile profilometers and atomic force microscopes.

### `Surface` class

| Manufacturer           | File Format            | Reading         | Writing |
|------------------------|------------------------|-----------------|---------|
| Bruker Alicona         | `.al3d`                | Yes             | No      |
| Zygo                   | `.dat`                 | Yes             | No      |
| NanoFocus              | `.nms`                 | Yes             | No      |
| Bruker                 | `.opd`                 | Yes             | No      |
| Digital Metrology      | `.os3d`                | Yes             | No      |
| Sensofar               | `.plu`                 | Yes             | No      |
| Sensofar               | `.plux`                | Yes             | No      |
| ISO 25178-71           | `.sdf`                 | Yes             | No      |
| 3D Systems             | `.stl`                 | No              | Yes     |
| Digital Surf           | `.sur`                 | Yes             | Yes     |
| TrueMap                | `.tmd`                 | Yes             | No      |
| Keyence                | `.vk3`                 | Yes             | No      |
| Keyence                | `.vk4`                 | Yes             | No      |
| Keyence                | `.vk6`                 | Yes             | No      |
| Keyence                | `.vk7`                 | Yes             | No      |
| OpenGPS                | `.x3p`                 | Yes             | No      |
| Generic                | `.xyz`                 | Yes             | No      |
| KLA Zeta               | `.zmg`                 | Yes             | No      |

### `Profile` class

| Manufacturer           | File Format            | Reading         | Writing |
|------------------------|------------------------|-----------------|---------|
| Digital Surf           | `.pro`                 | Yes             | Yes     |

### `Reflectance` class

| Manufacturer           | File Format            | Reading         | Writing |
|------------------------|------------------------|-----------------|---------|
| RAS project            | `.rmf`                 | Yes             | Yes     |

### `Series` class

| Manufacturer           | File Format            | Reading         | Writing |
|------------------------|------------------------|-----------------|---------|
| Digital Surf           | `.ssur`                | No              | Yes     |

## Available parameters

### Field parameters for the `Surface` class

The following field parameters from the ISO 25178-2 standard are available for the `Surface` class:

| Category     | Parameter  | Full Parameter Name               | Validated Against |
|--------------|------------|-----------------------------------|-------------------|
| Height       | `Sq`       | Root-mean-square height           | MountainsMap 11   |
| Height       | `Ssk`      | Skewness                          | MountainsMap 11   |
| Height       | `Sku`      | Kurtosis                          | MountainsMap 11   |
| Height       | `Sp`       | Maximum peak height               | MountainsMap 11   |
| Height       | `Sv`       | Maximum pit depth                 | MountainsMap 11   |
| Height       | `Sz`       | Maximum height                    | MountainsMap 11   |
| Height       | `Sa`       | Arithmetic mean height            | MountainsMap 11   |
| Spatial      | `Sal`      | Autocorrelation length            | MountainsMap 11   |
| Spatial      | `Str`      | Texture-aspect ratio              | MountainsMap 11   |
| Hybrid       | `Sdq`      | Root-mean-square gradient         | MountainsMap 11   |
| Hybrid       | `Sdr`      | Developed interfacial area ratio  | MountainsMap 11   |
| Functional   | `Smr`      | Areal material ratio              | MountainsMap 11   |
| Functional   | `Smc`      | Inverse areal material ratio      | MountainsMap 11   |
| Functional   | `Sdc`      | Material ratio height difference  | MountainsMap 11   |
| Functional   | `Vm`       | Material volume                   | MountainsMap 11   |
| Functional   | `Vv`       | Void volume                       | MountainsMap 11   |
| Functional   | `Vmp`      | Peak material volume              | MountainsMap 11   |
| Functional   | `Vmc`      | Core material volume              | MountainsMap 11   |
| Functional   | `Vvc`      | Core void volume                  | MountainsMap 11   |
| Functional   | `Vvv`      | Pit void volume                   | MountainsMap 11   |
| Functional   | `Sk`       | Core Height                       | MountainsMap 11   |
| Functional   | `Spk`      | Reduced peak height               | MountainsMap 11   |
| Functional   | `Svk`      | Reduced pit depth                 | MountainsMap 11   |
| Functional   | `Smrk1`    | Upper bearing area                | MountainsMap 11   |
| Functional   | `Smrk2`    | Lower bearing area                | MountainsMap 11   |
| Functional   | `Sak1`     | Area of the hills                 | MountainsMap 11   |
| Functional   | `Sak2`     | Area of the dales                 | MountainsMap 11   |
| Functional   | `Spkx`     | Maximum peak height               | MountainsMap 11   |
| Functional   | `Svkx`     | Maximum pit depth                 | MountainsMap 11   |

### Field parameters for the `Profile` class

The following field parameters from the ISO 21920-2 standard are available for the `Profile` class:

| Category     | Parameter  | Full Parameter Name                       | Validated Against |
|--------------|------------|-------------------------------------------|-------------------|
| Height       | `Rq`       | Root-mean-square height                   | MountainsMap 11   |
| Height       | `Rsk`      | Skewness                                  | MountainsMap 11   |
| Height       | `Rku`      | Kurtosis                                  | MountainsMap 11   |
| Height       | `Rt`       | Total height                              | MountainsMap 11   |
| Height       | `Rpt`      | Maximum hill height                       | MountainsMap 11   |
| Height       | `Rp`       | Mean hill height                          | MountainsMap 11   |
| Height       | `Rvt`      | Maximum dale depth                        | MountainsMap 11   |
| Height       | `Rv`       | Mean dale depth                           | MountainsMap 11   |
| Height       | `Rzx`      | Maximum height                            | MountainsMap 11   |
| Height       | `Rz`       | Mean height                               | MountainsMap 11   |
| Height       | `Ra`       | Arithmetic mean absolute height           | MountainsMap 11   |
| Hybrid       | `Rdq`      | Root-mean-square gradient                 | MountainsMap 11   |
| Hybrid       | `Rda`      | Arithmetic mean absolute gradient         | MountainsMap 11   |
| Hybrid       | `Rdt`      | Maximum absolute gradient                 | MountainsMap 11   |
| Hybrid       | `Rdl`      | Developed length                          | MountainsMap 11   |
| Hybrid       | `Rdr`      | Developed length ratio                    | MountainsMap 11   |
| Functional   | `Rmr`      | Material ratio                            | MountainsMap 11   |
| Functional   | `Rmc`      | Inverse material ratio                    | MountainsMap 11   |
| Functional   | `Rdc`      | Profile section height difference         | MountainsMap 11   |
| Functional   | `Rvm`      | Material volume                           | MountainsMap 11   |
| Functional   | `Rvv`      | Void volume                               | MountainsMap 11   |
| Functional   | `Rvmp`     | Hill material volume                      | MountainsMap 11   |
| Functional   | `Rvmc`     | Core material volume                      | MountainsMap 11   |
| Functional   | `Rvvc`     | Core void volume                          | MountainsMap 11   |
| Functional   | `Rvvv`     | Dale void volume                          | MountainsMap 11   |
| Functional   | `Rk`       | Core Height                               | MountainsMap 11   |
| Functional   | `Rpk`      | Reduced hill height                       | MountainsMap 11   |
| Functional   | `Rvk`      | Reduced dale depth                        | MountainsMap 11   |
| Functional   | `Rmrk1`    | Material ratio of the reduced hill height | MountainsMap 11   |
| Functional   | `Rmrk2`    | Material ratio of the reduced dale depth  | MountainsMap 11   |
| Functional   | `Rak1`     | Upper area                                | MountainsMap 11   |
| Functional   | `Rak2`     | Lower area                                | MountainsMap 11   |
| Functional   | `Rpkx`     | Maximum hill height                       | MountainsMap 11   |
| Functional   | `Rvkx`     | Maximum dale depth                        | MountainsMap 11   |

## Contributing

RAS is an open-source project and contributions are welcome.

- `Found a bug?` Please open an [Issue](https://github.com/roughscience/RAS/issues) on GitHub.
- `Want more compatible file formats, new parameters or new features?` Open an [Issue](https://github.com/roughscience/RAS/issues) or a [Pull Request](https://github.com/roughscience/RAS/pulls) on GitHub.
Please add appropriate unit tests to your contribution to ensure validation.
If you want to read a new file format, please add a testing file and ideally the file format specification.

## License

This project is licensed under the Apache License 2.0 - see the [LICENSE](LICENSE) file for details.
