import std;
import video_matroska from "..";

fn main() {
    let mg: u8[4] = [26, 69, 223, 163];
    var m = video_matroska::MkvSpec { timecode_scale_ns: 1000000, video_tracks: 1, audio_tracks: 2, sub_tracks: 1 };
    let r = video_matroska::read_tracks(mg[..], m);
    assert(r.ok && r.total_tracks == 4 && r.has_video);

    var empty = video_matroska::MkvSpec { timecode_scale_ns: 1000000, video_tracks: 0, audio_tracks: 0, sub_tracks: 0 };
    let e = video_matroska::read_tracks(mg[..], empty);
    assert(!e.ok && e.rc == 3);
    assert(video_matroska::matroska_diagnostic(e.rc) == "invalid_track_counts");
    print("E2E OK");
}
