#!/bin/sh
# Copy the shared modules into every integration. Run after editing a file here.
# Use --check to fail (exit 1) when a copy differs, without writing.
set -e
here=$(cd "$(dirname "$0")" && pwd)
root=$(dirname "$here")
targets="
$root/ha-aermec-minimodbus10/custom_components/aermec_minimodbus10
$root/ha-aermec-vmf-e6/custom_components/aermec_vmf_e6
$root/ha-temperature-collector/custom_components/temperature_collector
$root/ha-waveshare-modbus-relay/custom_components/waveshare_modbus_relay
$root/ha-modbus-energy-meter/custom_components/modbus_energy_meter
$root/ha-clivet-ckn-xhe2i/custom_components/clivet_ckn_xhe2i
"
status=0
for target in $targets; do
  for file in "$here"/*.py; do
    name=$(basename "$file")
    if [ "$1" = "--check" ]; then
      cmp -s "$file" "$target/$name" || { echo "differs: $target/$name"; status=1; }
    else
      cp "$file" "$target/$name"
    fi
  done
done
exit $status
