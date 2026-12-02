cd /media/nx/SSD250GB/glm53-jetson

echo "===== FUTURE IMPORTS ====="
grep -Rn "from __future__ import annotations" \
    glm53_flash scripts tests experiments

echo "===== MODERN TYPE HINTS ====="
grep -RnE 'list\[|dict\[|tuple\[|str \| None|int \| None' \
    glm53_flash scripts tests experiments

echo "===== NEW PYTORCH APIs ====="
grep -RnE 'torch\.autocast|set_float32_matmul_precision|weights_only|bfloat16' \
    glm53_flash scripts tests experiments

echo "===== REQUIREMENTS ====="
cat requirements.txt
