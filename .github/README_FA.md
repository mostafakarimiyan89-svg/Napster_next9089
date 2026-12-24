# Napster Next Android — نسخه 0.5.0

پروژه اندروید Kotlin/Jetpack Compose با دریافت اشتراک، انتخاب سرور و ساخت outbound برای Xray.

## امکانات سورس
- دریافت HTTP/HTTPS subscription و تشخیص VLESS، VMess، Trojan و Shadowsocks
- پشتیبانی از subscription متن ساده و Base64
- ذخیره و نمایش فهرست سرورها و انتخاب پروفایل
- تبدیل لینک‌های متداول به outbound JSON برای Xray
- مسیرهای متداول TCP، WebSocket، gRPC و XHTTP؛ TLS و Reality (با پارامترهای لازم)
- سرویس Android VpnService، TUN و اتصال CoreController با AndroidLibXrayLite
- اتصال/قطع اتصال و اعلان foreground

## ساخت APK
1. Android Studio، Android SDK، Android NDK و Go را نصب کنید.
2. فایل پروژه را در Android Studio باز کنید و Gradle Sync انجام دهید.
3. از ریشه پروژه اسکریپت `./build_xray_android.sh` را اجرا کنید تا `app/libs/libv2ray.aar` ساخته شود.
4. سپس از Android Studio گزینه Build APK را اجرا کنید.

## محدودیت‌ها و وضعیت اعتبارسنجی
این بسته سورس توسعه‌ای است، نه APK تأییدشده. در محیط ایجاد این فایل Android SDK/NDK و Gradle قابل‌استفاده موجود نبود؛ بنابراین APK کامپایل و روی گوشی آزمایش نشده است. پشتیبانی URI به پارامترها و فرمت دقیق ارائه‌دهنده بستگی دارد؛ پلاگین‌های خاص Shadowsocks، برخی transportها و قالب‌های اختصاصی اشتراک ممکن است پشتیبانی نشوند. پیش از انتشار باید روی دستگاه واقعی و چند کانفیگ غیرحساس آزمایش شود.

لینک اشتراک و URI کانفیگ‌ها در SharedPreferences محلی ذخیره می‌شوند و در این نسخه رمزنگاری‌شده نیستند؛ از اشتراک‌گذاری APK همراه با داده‌های شخصی و انتشار لاگ‌ها خودداری کنید.

## مجوز موتور
AndroidLibXrayLite / Xray-core با مجوز متن‌باز LGPL-3.0 ارائه می‌شود. هنگام توزیع نسخه نهایی، مجوزها و تعهدات متن‌باز وابستگی‌ها را رعایت کنید.
