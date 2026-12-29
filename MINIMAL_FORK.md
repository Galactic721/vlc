# Minimal `libvlc` 4.0 Fork (for Vela Player)

This fork trims `videolan/vlc` (4.0 `master` branch, ABI `libvlc.so.12`) down to a lean, player-only multimedia engine consumed by the companion Rust GTK4/Libadwaita desktop app (**Vela**).

## Design Principle

Instead of deleting hundreds of C source files (which breaks upstream security rebases and build lists), unused features and modules are cleanly disabled via Meson (`scripts/meson-minimal.ini`). This gives a drastically smaller, faster-to-build `libvlc` while remaining trivial to rebase against upstream VLC 4.0 fixes.

## Removed / Disabled

- **UIs & remote controls:** Qt/QML UI, Skins2, ncurses, Lua runtime/HTTP/extensions, LIRC, RC/telnet, gestures, VLC hotkeys, D-Bus control (handled natively by Vela via MPRIS2)
- **Explicitly stripped:** Audio equalizer (`equalizer`, `param_eq`, DSP effects), optical disc playback (DVD/Blu-ray/VCD/CD-DA), Chromecast
- **Streaming & encoding:** Stream outputs (`stream_outputs`), VLM (`videolan_manager`), add-on manager, x264/x265/x262/rav1e/fdk-aac/twolame/theoraenc/shine
- **Capture & tuners:** V4L2, screen capture, DVB/ATSC, FireWire, DeckLink, SDI, RDP/VNC, NDI
- **Discovery & network shares:** Avahi, UPnP, microdns, MTP, udev/udisks, SMB/NFS/SFTP, podcasts, radio, SAP, medialibrary
- **Visualizations & gimmick filters:** goom, projectM, vsxu, glspectrum, visual, puzzle, wall, panoramix, sepia, vhs, oldmovie, psychedelic, motionblur, ripple, wave, opencv, sam3
- **Legacy OS backends:** OSS, sndio, KAI, WASAPI, DirectX, D3D11/DXVA2, macOS AVFoundation, OpenMAX IL, GStreamer decode, ASCII/caca

## Kept (Core Playback Engine)

- **Containers & codecs:** FFmpeg (`avcodec`, `avformat`, `swresample`, `swscale`, merged plugins), MKV/Matroska, `dav1d`/AV1, VP8/VP9, H.264/HEVC, AAC, Opus, FLAC, Vorbis, OGG, MP3
- **Hardware decode:** VA-API (`libva`), VDPAU, NVDEC
- **Display & audio:** Wayland, X11/XCB, OpenGL/GLES2, Vulkan/`libplacebo`, PipeWire, PulseAudio, ALSA
- **Subtitles & text:** `libass`, FreeType, Fontconfig, FriBidi, HarfBuzz, WebVTT CSS engine
- **Direct URL playback:** HTTP/HTTPS (GnuTLS), adaptive HLS/DASH

## Build

Requires **Meson >= 1.10.0** (Ubuntu 24.04 ships 1.3.2; use `pipx`/`pip install --upgrade meson` or the GNOME 49+ / Freedesktop 26.08 Flatpak SDK).

```bash
./scripts/build-libvlc.sh
```

Output lands in `build-minimal/install` (`lib/libvlc.so.12`, `include/vlc/`, `lib/vlc/plugins/`).

## License

GPLv2+ (matching upstream VLC / `libvlc`). Original copyright notices are preserved.
