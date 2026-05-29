# Conservation Spectral — Reproducibility Package

Complete reproducibility suite for the Conservation Spectral Framework experiments.

## Quick Start

```bash
# Install dependencies
pip install -r requirements.txt

# Run all experiments
bash run_all.sh
```

## Docker

```bash
docker build -t conservation-reproducibility .
docker run --rm conservation-reproducibility
```

## Experiment List

18 runnable experiments across 4 categories. See [RESULTS.md](RESULTS.md) for detailed results.

| # | Experiment | Script | Runtime |
|---|-----------|--------|---------|
| 1 | Tension Eigenbasis Validation | `tension-eigenbasis/fast_stat_validation.py` | ~30s |
| 2 | Symplectic Music Integrator | `symplectic-music/symplectic_integrator.py` | ~15s |
| 3 | Symplectic Phase Space | `symplectic-music-phase-space/experiment.py` | ~20s |
| 4 | Field Dynamics | `field-dynamics/run_all.py` | ~45s |
| 5 | Cross-Domain Eigenbasis | `cross-domain-eigenbasis/experiment.py` | ~60s |
| 6 | Cross-Cultural Eigenbasis | `cross-cultural-eigenbasis/experiment.py` | ~40s |
| 7 | Betti Computation | `betti-computation/compute_betti.py` | ~20s |
| 8 | Voronoi Traditions | `voronoi-traditions/voronoi_traditions.py` | ~10s |
| 9 | Linguistic Spectral | `linguistic-spectral/linguistic_spectral.py` | ~30s |
| 10 | Ecosystem Conservation | `ecosystem-conservation/ecosystem_conservation.py` | ~15s |
| 11 | Protein Folding | `protein-conservation/protein_conservation.py` | ~20s |
| 12 | Financial Markets | `financial-conservation/financial_conservation.py` | ~25s |
| 13 | Social Networks | `social-conservation/analysis.py` | ~15s |
| 14 | Cospectral Graphs | `cospectral-explorer/cospectral_explorer.py` | ~20s |
| 15 | Ising Model | `ising-tension-graph/fast_experiment.py` | ~60s |
| 16 | Kernel Conservation | `kernel-conservation/experiment.py` | ~30s |
| 17 | Conservation Gradient | `conservation-gradient/experiment.py` | ~45s |
| 18 | Neural Conservation | `neural-conservation/experiment.py` | ~60s |

**Total suite runtime:** ~8-10 minutes

## Structure

```
reproducibility/
├── README.md           # This file
├── RESULTS.md          # Detailed results for every experiment
├── requirements.txt    # Python dependencies
├── run_all.sh          # Master runner script
├── Dockerfile          # Containerized reproducibility
└── ../experiments/     # Actual experiment code (symlinked)
```

## Requirements

- Python 3.9+
- 8 GB RAM
- No GPU required

## License

Research reproducibility package. See parent repository for license.

Part of the [SuperInstance OpenConstruct](https://github.com/SuperInstance/OpenConstruct) ecosystem.
