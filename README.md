# tigr_android

Android from Tigr: JNI, logcat, assets, overlay windows, gestures, activity and
accessibility service entry points. Android arm64, armv7 and x86_64. arm64 builds with
DaoMai 0.2.53 or later; armv7 and x86_64 need 0.2.54 or later (indirect C calls).

## Install

```powershell
daomai install tigr_android
```

## Quick start

```tigr
from android.jni import Jni
from android.log import log_info

JNI = Jni()


@callback("C")
def JNI_OnLoad(vm: usize, reserved: usize) -> i32:
    log_info("loaded")
    return i32(65542)
```

Build it as a library with `daomai build --manifest-path tigr.toml --lib
--target=android-arm64`, `android-armv7` or `android-x86_64`. See [android/docs](android/docs/README.md).

## 32-bit and 64-bit

Tigr `int` is 64 bits, a C pointer is 32 bits on armv7. Handles and addresses stay `int`
in Tigr code; at a C boundary declare them `usize` and convert with `c_word` and
`from_word` from `android.cmem`. Do not use `usize(address)`: an arm64 pointer is tagged
and negative as an `int`. Tables of C pointers are `pointer_bytes()` apart.

## debug_net

`debug_net/tigr_net/` is the loopback-only part of `tigr_net` that the DaoMaiUI
view MCP server needs on Android. A debug build stages it in place of `tigr_net`.

## License

Copyright (c) 2026 conkiubebong. Apache License 2.0; see [LICENSE](LICENSE).
