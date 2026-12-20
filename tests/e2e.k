import std;
import iot_onewire from "..";

fn main() {
    // 25.00 C -> raw=400=0x0190 -> [144, 1, 0, 0, 127, 255, 12, 16, crc]
    // Let's compute valid 8-zero scratchpad (0.00 C, crc=0) and known byte sequence
    let zero_sp: const u8[9] = [0, 0, 0, 0, 0, 0, 0, 0, 0];
    let r0 = iot_onewire::read_measurement(zero_sp[..]);
    assert(r0.ok && r0.temp_centic == 0 && r0.crc_calc == 0);

    let bad_sp: const u8[9] = [0, 0, 0, 0, 0, 0, 0, 0, 1];
    let rb = iot_onewire::read_measurement(bad_sp[..]);
    assert(!rb.ok && rb.rc == 2);
    assert(iot_onewire::onewire_diagnostic(rb.rc) == "onewire_crc8_mismatch");

    let short_sp: const u8[4] = [0, 0, 0, 0];
    let b1 = iot_onewire::read_measurement(short_sp[..]);
    assert(!b1.ok && b1.rc == 1);
    assert(iot_onewire::onewire_diagnostic(0) == "ok");
    assert(iot_onewire::onewire_diagnostic(1) == "truncated_onewire_scratchpad");
    print("E2E OK");
}
