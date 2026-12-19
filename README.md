# Moduli condivisi tra le integrazioni

`modbus_line.py` (bus Modbus condiviso) e `cloud_mqtt.py` (mirror MQTT) sono copiati identici in ha-aermec-minimodbus10, ha-aermec-vmf-e6 e ha-temperature-collector, perché HACS installa un solo repo per volta.

Si modificano **solo qui**; poi `sh sync.sh` aggiorna le tre copie e `sh sync.sh --check` segnala le differenze.
