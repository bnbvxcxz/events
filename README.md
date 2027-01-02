# Events

A Pebble watchface that logs watch and phone events as they happen, designed to fit Pebble Time 2 (`emery`) and newer Pebble features.

## Features

- Runs full-width on `aplite`, `basalt`, `diorite`, and `emery` (Pebble Time 2), and resizes for Timeline Quick View (`unobstructed_area_service`).
- Fixed-size ring buffer and FIFO animation queue in `src/c/event_log.{h,c}` with no `malloc`. Ignores duplicate state updates and persists history in chunks across reloads.
- Plugin registry in `src/c/plugins.{h,c}` for on-watch sources: `time` (12h/24h, configurable interval), `quiet_time`, `bluetooth`, `battery`, `focus` (off by default), and `health` step milestones (`PBL_HEALTH`).
- Phone-side sources in `src/pkjs/index.js` using Pebble 2.0+'s `Pebble.subscribeToSource()` preview API for `music/track`, `phone/phone_state`, and optional `calendar/event`.
- On color watches, only the newest entry of each type stays bright; older ones dim to `GColorDarkGray`. If the latest active line overflows, it scrolls once on open and again on a wrist flick or firm tap.
- PebbleKit JS settings page for theme (Dark, Light, or scheduled Auto), text size (`Small` Terminus 12, `Normal` Terminus 14, `Large` Gothic 18, `XL` Gothic 24), time format and interval, vibration, and individual source toggles.

## Building

Requires `pebble-tool` and Pebble SDK 4.x:

```bash
pebble build
pebble install --cloudpebble        # or --emulator emery
pebble screenshot --cloudpebble shot.png
```

## Credits

This is a rewrite inspired by Chris Lewis's ([C-D-Lewis](https://github.com/C-D-Lewis/pebble-dev/tree/master/watchfaces/events)) original Events watchface. None of his code is used here.
