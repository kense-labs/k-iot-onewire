namespace iot_onewire;

import std;
import .internal.iot_onewire_core;

struct OneWireTemp {
    ok:          bool = false,
    rc:          i64  = 0,
    temp_centic: i64  = 0, // 0.01 C
    crc_calc:    i64  = 0,
}

inline fn onewire_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_onewire_scratchpad"; }
    return "onewire_crc8_mismatch";
}

inline fn read_measurement(scratch: const u8[:]) -> OneWireTemp {
    if scratch.len < 9 {
        return OneWireTemp { ok: false, rc: 1, .. };
    }
    let crc = iot_onewire_core::crc8_maxim(scratch, 8);
    if crc != (scratch[8] as i64) {
        return OneWireTemp { ok: false, rc: 2, crc_calc: crc, .. };
    }
    var raw = (scratch[0] as i64) + (scratch[1] as i64) * 256;
    if raw >= 32768 { raw = raw - 65536; }
    // DS18B20 resolution 1/16 C = 6.25 centi-C -> (raw * 100) / 16
    let centic = (raw * 100) / 16;
    return OneWireTemp { ok: true, rc: 0, temp_centic: centic, crc_calc: crc };
}
