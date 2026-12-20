import std;
import video_matroska from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let good_m: u8[4] = [26, 69, 223, 163];
    let bad_m:  u8[4] = [0, 0, 0, 0];
    for mi in 0..2 {
        for vt in 0..2 {
            for at in 0..2 {
                var s = video_matroska::MkvSpec { timecode_scale_ns: 1000000, video_tracks: vt, audio_tracks: at, sub_tracks: 0 };
                let res = if mi == 1 {
                    video_matroska::read_tracks(good_m[..], s)
                } else {
                    video_matroska::read_tracks(bad_m[..], s)
                };
                let exp = (mi == 1) && (vt + at > 0);
                let post = if exp {
                    res.rc == 0 && res.total_tracks == vt + at && res.has_video == (vt > 0)
                } else {
                    res.rc > 0 && res.total_tracks == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
