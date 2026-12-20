import std;
import iot_onewire from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn ref_crc8(buf: const u8[:]) -> u8 {
    var crc: i64 = 0;
    for i in 0..8 {
        var b = buf[i] as i64;
        for bit in 0..8 {
            let mix = (crc ^ b) & 1;
            crc = crc >> 1;
            if mix != 0 { crc = crc ^ 140; }
            b = b >> 1;
        }
    }
    return crc as u8;
}

fn main() {
    var idx: i64 = 0;
    let los:      const u8[4] = [0, 16, 144, 240];
    let his:      const u8[2] = [0, 1];
    let corrupts: const u8[2] = [0, 1];
    for li in 0..4 {
        for hi in 0..2 {
            for ci in 0..2 {
                var sp: u8[9] = [los[li], his[hi], 0, 0, 127, 255, 12, 16, 0];
                sp[8] = ((ref_crc8(sp[..]) as i64) ^ (corrupts[ci] as i64)) as u8;
                let exp = corrupts[ci] == 0;
                let r = iot_onewire::read_measurement(sp[..]);
                let raw = (los[li] as i64) + (his[hi] as i64) * 256;
                let post = if exp { r.rc == 0 && r.temp_centic == (raw * 100) / 16 } else { r.rc == 2 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
