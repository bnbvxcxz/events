# Events

A rewrite of the [Events](https://github.com/C-D-Lewis/pebble-dev/tree/master/watchfaces/events) watchface by Chris Lewis (C-D-Lewis), updated to fit Pebble Time 2 (`emery`) and newer Pebble features.

## What changed

- Runs full-width on `aplite`, `basalt`, `chalk`, `diorite`, and `emery` (Pebble Time 2), and resizes for Timeline Quick View (`unobstructed_area_service`).
- Replaced storage and animation handling with a fixed-size ring buffer and FIFO animation queue in `src/c/event_log.{h,c}`. It doesn't use `malloc`, ignores duplicate state updates, and persists history in chunks across reloads.
- Moved event sources into a plugin registry (`src/c/plugins.{h,c}`). Built-in sources cover `time` (12h/24h, configurable interval), `quiet_time`, `bluetooth`, `battery`, `focus` (off by default), and `health` step milestones (`PBL_HEALTH`).
- Added phone-side sources in `src/pkjs/index.js` using Pebble 2.0+'s `Pebble.subscribeToSource()` preview API for `music/track`, `phone/phone_state`, and optional `calendar/event`.
- On color watches, only the newest entry of each type stays bright; older ones dim to `GColorDarkGray`. If the latest active line overflows, it scrolls once on open and again on a wrist flick or firm tap.
- Added a PebbleKit JS settings page for theme (Dark, Light, or scheduled Auto), text size (`Small` Lucida 12, `Normal` Lucida 15, `Large` Gothic 18, `XL` Gothic 24), time format and interval, vibration, and individual source toggles.

## Building

Requires `pebble-tool` and Pebble SDK 4.x:

```bash
pebble build
pebble install --cloudpebble        # or --emulator emery
pebble screenshot --cloudpebble shot.png
```
