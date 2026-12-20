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
    assert(video_matroska::matroska_diagnostic(0) == "ok");
    assert(video_matroska::matroska_diagnostic(1) == "invalid_ebml_magic");
    assert(video_matroska::matroska_diagnostic(2) == "invalid_timecode_scale");
    assert(video_matroska::matroska_diagnostic(3) == "invalid_track_counts");
    assert(video_matroska::matroska_diagnostic(99) == "unknown_error");
    var cov_s_1 = video_matroska::MkvSpec { timecode_scale_ns: 0, video_tracks: 1, audio_tracks: 2, sub_tracks: 1 };
    let cov_r_1 = video_matroska::read_tracks(mg[..], cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    var cov_s_2 = video_matroska::MkvSpec { timecode_scale_ns: 1000000, video_tracks: -1, audio_tracks: 2, sub_tracks: 1 };
    let cov_r_2 = video_matroska::read_tracks(mg[..], cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    let cov_e1 = video_matroska::read_tracks("", m);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    print("E2E OK");
}
