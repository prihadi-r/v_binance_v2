#!/usr/bin/env bash
# Buktikan image terkompilasi: tidak ada .py modul (kecuali manifest) dan tidak ada .pyc.
set -euo pipefail
IMAGE="${1:-v_binance:18.2.10.7.0}"
echo "== memeriksa $IMAGE"
out="$(docker run --rm --entrypoint bash "$IMAGE" -c \
  "find /mnt/extra-addons -name '*.py'; echo '---PYC'; find /mnt/extra-addons -name '*.pyc' | wc -l; echo '---SO'; find /mnt/extra-addons -name '*.so' | wc -l")"

py_files="$(printf '%s\n' "$out" | sed -n '1,/---PYC/p' | grep -v -- '---PYC' || true)"
pyc_count="$(printf '%s\n' "$out" | sed -n '/---PYC/,/---SO/p' | grep -v -- '---' || true)"
so_count="$(printf '%s\n' "$out" | sed -n '/---SO/,$p' | grep -v -- '---' || true)"

unexpected="$(printf '%s\n' "$py_files" | grep -v '__manifest__.py$' | grep -v '^$' || true)"
printf "berkas .py : %s\n" "$(printf '%s\n' "$py_files" | grep -c . || true)"
printf "berkas .pyc: %s\n" "$pyc_count"
printf "ekstensi .so: %s\n" "$so_count"

fail=0
[[ -z "$unexpected" ]] || { echo "GAGAL: ada .py selain manifest:"; echo "$unexpected"; fail=1; }
[[ "$pyc_count" == "0" ]] || { echo "GAGAL: ditemukan .pyc"; fail=1; }
(( so_count >= 19 )) || { echo "GAGAL: ekstensi .so kurang dari 19"; fail=1; }
(( fail == 0 )) && echo "OK: image bersih (hanya manifest + .so)"
exit "$fail"
