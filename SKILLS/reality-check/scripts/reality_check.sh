#!/bin/bash
# Reality Check — collects live system state for anti-hallucination verification
# Output is injected into the agent prompt; the agent compares it against memory notes

echo "=== REALITY CHECK: $(date -u '+%Y-%m-%d %H:%M:%S UTC') ==="
echo ""

# 1. Ollama model state
echo "--- OLLAMA MODELS IN MEMORY ---"
ollama list --no-trunc 2>/dev/null | head -20 || echo "ERROR: ollama not reachable"
echo ""

# 2. Loaded models (what's actually in GPU right now)
echo "--- CURRENTLY LOADED MODELS ---"
curl -s http://localhost:11434/api/tags 2>/dev/null | python3 -c "
import sys, json
data = json.load(sys.stdin)
for m in data.get('models', []):
    name = m['name']
    size = m.get('size', 0) / (1024**3)
    print(f'{name}: {size:.1f}GB')
" || echo "ERROR: Ollama API unreachable"
echo ""

# 3. MAX_LOADED_MODELS setting
echo "--- MAX_LOADED MODELS CONFIG ---"
grep -r 'MAX_LOADED' /etc/systemd/system/ollama.service.d/override.env.conf 2>/dev/null || \
grep -r 'MAX_LOADED' /etc/systemd/system/ollama.service.d/ 2>/dev/null || \
echo "Unknown — no override found (effective: check Ollama config)"
echo ""

# 4. Disk state
echo "--- DISK USAGE ---"
df -h / | tail -1 | awk '{print $6": "$5" used ("$4" free)"}'
echo ""

# 5. NVRM GPU memory
echo "--- NVIDIA GPU MEMORY ---"
nvidia-smi --query-gpu=name,memory.total,memory.used,memory.free,temperature.gpu,power.draw,power.limit --format=csv,noheader 2>/dev/null || echo "ERROR: nvidia-smi failed"
echo ""

# 6. Ollama service state
echo "--- SERVICE STATUS ---"
echo "Ollama: $(systemctl is-active ollama 2>/dev/null || echo 'UNKNOWN')"
echo ""

# 7. Running processes that matter
echo "--- RELEVANT PROCESSES ---"
ps -eo pid,pcpu,pmem,cmd --sort=-%mem | head -10
echo ""

# 8. Hermes cron jobs (are they actually scheduled?)
echo "--- HERMES CRON JOBS ---"
hermes cron list 2>/dev/null || echo "ERROR: hermes cron unavailable"
echo ""

# 9. Vault layer file counts (if vault exists)
echo "--- VAULT LAYER COUNTS ---"
vault_dir="$HOME/.hermes/vault"
for layer in "$vault_dir/1st" "$vault_dir/2nd" "$vault_dir/3rd"; do
    if [ -d "$layer" ]; then
        count=$(find "$layer" -type f 2>/dev/null | wc -l)
        echo "$(basename $layer): $count files"
    else
        echo "$(basename $layer): directory missing"
    fi
done
echo ""

# 10. Memory notes size (from Hermes internal state - check config files that exist on disk)
echo "--- MEMORY FILES ON DISK ---"
mem_files=(
    "$HOME/.hermes/memories/memory.md"
    "$HOME/.hermes/memories/user.md"
    "$HOME/.hermes/config.yaml"
)
for mf in "${mem_files[@]}"; do
    if [ -f "$mf" ]; then
        chars=$(wc -c < "$mf")
        echo "$(basename $mf): $chars chars on disk"
    else
        echo "$(basename $mf): not on disk (managed internally by Hermes)"
    fi
done
