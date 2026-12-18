# Napster Next — Xray engine integration (0.3.0 source)

## What is now wired in source
- Android `VpnService` creates a real TUN descriptor.
- The descriptor is passed to the Xray `CoreController.startLoop(configJson, tunFd)`.
- Xray's `tun` inbound is injected into the supplied JSON config.
- The Xray TUN outbound sockets are bound to the physical network interface discovered before VPN establishment, avoiding routing the core back into its own tunnel.
- Start/stop lifecycle, foreground notification and VPN consent flow are included.

## Important: native engine build is a required step
The Xray native AAR is not committed in this ZIP. Build it from the official AndroidLibXrayLite source using:

```bash
chmod +x build_xray_android.sh
./build_xray_android.sh
```

Requirements: Git, Go 1.27+ toolchain, Android SDK + NDK, JDK, and gomobile (the script installs gomobile if absent). This downloads the official `2dust/AndroidLibXrayLite` source and builds `app/libs/libv2ray.aar`. The library is LGPL-3.0; preserve its license and provide corresponding source/attribution when distributing.

Then open in Android Studio, sync Gradle, and build the APK.

## How to test the current connection path
In the app, paste a complete Xray JSON client configuration with at least one valid `outbounds` entry. The app adds the Android TUN inbound. Do not paste a `vless://` or `vmess://` share URI into this JSON field.

A real server/profile is required. No server credentials are bundled. Never share private subscription URLs or UUIDs publicly.

## Not yet implemented
- One-tap conversion of VMess/VLESS/Trojan/SS share URIs into Xray JSON (the engine supports protocol outbounds once correctly configured; the app's share-link parser is a separate task).
- QR scanning, subscription management UI, ping selection and live traffic counters.
- End-to-end testing on a physical Android device and signed release APK.

## Build note
This project was not compiled in this environment because Android SDK, NDK, Go and Gradle are not installed here. The service and generated AAR integration therefore still require a local build and device validation. The source must not be described as a verified working VPN until that test succeeds.


## نکات نسخه 0.5.0
- TUN inbound با `port: 0` ساخته می‌شود و FD رابط VpnService به `CoreController.startLoop(config, fd)` داده می‌شود.
- پیکربندی outbound از پروفایل‌های URI در `XrayOutboundBuilder.kt` ساخته می‌شود.
- هنوز build APK و آزمایش واقعی روی دستگاه انجام نشده است؛ نتیجه نهایی اتصال به سازگاری نسخه AAR ساخته‌شده و پارامترهای سرور بستگی دارد.
