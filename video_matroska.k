namespace video_matroska;

import std;
import .internal.video_matroska_core;

struct MkvSpec {
    timecode_scale_ns: i64 = 1000000,
    video_tracks:      i64 = 1,
    audio_tracks:      i64 = 1,
    sub_tracks:        i64 = 0,
}

struct MkvTracks {
    ok:           bool = false,
    rc:           i64  = 0,
    total_tracks: i64  = 0,
    has_video:    bool = false,
}

inline fn matroska_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ebml_magic"; }
    if rc == 2 { return "invalid_timecode_scale"; }
    if rc == 3 { return "invalid_track_counts"; }
    return "unknown_error";
}

inline fn read_tracks(magic: const u8[:], req: MkvSpec&) -> MkvTracks {
    if !video_matroska_core::valid_ebml_magic(magic) {
        return MkvTracks { ok: false, rc: 1, .. };
    }
    if req.timecode_scale_ns <= 0 {
        return MkvTracks { ok: false, rc: 2, .. };
    }
    if req.video_tracks < 0 || req.audio_tracks < 0 || req.sub_tracks < 0 {
        return MkvTracks { ok: false, rc: 3, .. };
    }
    let total = req.video_tracks + req.audio_tracks + req.sub_tracks;
    if total <= 0 || total > 64 {
        return MkvTracks { ok: false, rc: 3, .. };
    }
    return MkvTracks { ok: true, rc: 0, total_tracks: total, has_video: req.video_tracks > 0 };
}
