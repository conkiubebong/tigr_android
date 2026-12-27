# android

## Contents

- [Calling Java](#calling-java)
- [Logging](#logging)
- [Overlay apps](#overlay-apps)

## Calling Java

The main names can be imported from the package (`from android import Jni,
log_info, OverlayWindow`) or from their own file, as below.

```tigr
from android.jni import Jni

JNI = Jni()          # set JNI.env in JNI_OnLoad or in a native method

def uptime() -> int:
    return JNI.call_static_long("android/os/SystemClock", "uptimeMillis", "()J", [])
```

A Java exception is raised as `RuntimeError`. Local references made between
`JNI.push_frame()` and `JNI.pop_frame()` are released together.

## Logging

```tigr
from android.log import log_info, log_error

log_info("ready")    # logcat tag "tigr"
```

## Overlay apps

`app.tg` and `ui.tg` call a few small Java classes in the package
`dev.tigr.stub` (`Native`, `TigrActivity`, `TigrService`, `TigrView`,
`TigrTask`). An app that uses them must put those classes in its APK.
[Tigr Auto Touch](https://github.com/conkiubebong/TigrAutoTouch) has them in
`tools/oracle/java/`.
