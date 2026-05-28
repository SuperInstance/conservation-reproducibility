#!/bin/bash
set -e

echo "=== Conservation Spectral Reproducibility Suite ==="
echo "Started: $(date)"
echo

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
EXP_DIR="$SCRIPT_DIR/../experiments"
FAILED=""
PASSED=0
TOTAL=0

run_experiment() {
    local name="$1"
    local dir="$2"
    local script="$3"
    TOTAL=$((TOTAL + 1))
    echo "--- [$TOTAL] $name ---"
    if [ ! -f "$EXP_DIR/$dir/$script" ]; then
        echo "SKIP: $dir/$script not found"
        FAILED="$FAILED\n  SKIP: $name ($dir/$script)"
        return
    fi
    if (cd "$EXP_DIR/$dir" && python3 "$script" 2>&1); then
        PASSED=$((PASSED + 1))
        echo "  ✓ PASSED"
    else
        echo "  ✗ FAILED"
        FAILED="$FAILED\n  FAIL: $name ($dir/$script)"
    fi
    echo
}

# --- Core experiments ---
run_experiment "Tension Eigenbasis (Statistical Validation)" "tension-eigenbasis" "fast_stat_validation.py"
run_experiment "Symplectic Music Integrator" "symplectic-music" "symplectic_integrator.py"
run_experiment "Symplectic Music Phase Space" "symplectic-music-phase-space" "experiment.py"
run_experiment "Field Dynamics" "field-dynamics" "run_all.py"

# --- Domain applications ---
run_experiment "Cross-Domain Eigenbasis" "cross-domain-eigenbasis" "experiment.py"
run_experiment "Cross-Cultural Eigenbasis" "cross-cultural-eigenbasis" "experiment.py"
run_experiment "Betti Numbers (Musical Tradition Dial Space)" "betti-computation" "compute_betti.py"
run_experiment "Voronoi Tradition Classifier" "voronoi-traditions" "voronoi_traditions.py"
run_experiment "Linguistic Spectral Analysis" "linguistic-spectral" "linguistic_spectral.py"

# --- Scientific domains ---
run_experiment "Ecosystem Conservation" "ecosystem-conservation" "ecosystem_conservation.py"
run_experiment "Protein Folding Conservation" "protein-conservation" "protein_conservation.py"
run_experiment "Financial Market Conservation" "financial-conservation" "financial_conservation.py"
run_experiment "Social Network Conservation" "social-conservation" "analysis.py"

# --- Theoretical ---
run_experiment "Cospectral Graph Explorer" "cospectral-explorer" "cospectral_explorer.py"
run_experiment "Ising Tension Graph" "ising-tension-graph" "fast_experiment.py"
run_experiment "Kernel Conservation" "kernel-conservation" "experiment.py"
run_experiment "Conservation Gradient Descent" "conservation-gradient" "experiment.py"
run_experiment "Neural Network Conservation" "neural-conservation" "experiment.py"

# --- Summary ---
echo
echo "========================================="
echo "  RESULTS: $PASSED/$TOTAL passed"
if [ -n "$FAILED" ]; then
    echo -e "  Failures:\n$FAILED"
fi
echo "========================================="
echo "Finished: $(date)"

if [ "$PASSED" -ne "$TOTAL" ]; then
    exit 1
fi
