namespace iot_onewire_core;

import std;

inline fn crc8_maxim(buf: const u8[:], n: i64) -> i64 {
    var crc: i64 = 0;
    for i in 0..n {
        var b = buf[i] as i64;
        for bit in 0..8 {
            let mix = (crc ^ b) & 1;
            crc = crc >> 1;
            if mix != 0 { crc = crc ^ 140; } // 0x8C reflected polynomial
            b = b >> 1;
        }
    }
    return crc;
}
