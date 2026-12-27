# tigr_android

Android from Tigr: JNI, logcat, assets, overlay windows, gestures, activity and
accessibility service entry points. Android arm64 only; build with DaoMai 0.2.53.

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
def JNI_OnLoad(vm: int, reserved: int) -> i32:
    log_info("loaded")
    return i32(65542)
```

Build it as a library with `daomai build --manifest-path tigr.toml --lib
--target=android-arm64`. See [android/docs](android/docs/README.md).

## debug_net

`debug_net/tigr_net/` is the loopback-only part of `tigr_net` that the DaoMaiUI
view MCP server needs on Android. A debug build stages it in place of `tigr_net`.

## License

Copyright (c) 2026 conkiubebong. Apache License 2.0; see [LICENSE](LICENSE).
