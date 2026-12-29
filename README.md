# Ramiq11 | رشيق 11

[Download from Releases · تحميل الإصدار](https://github.com/duskvein1/Ramiq11/releases/latest)

## English

Ramiq11 applies reversible gaming and background activity settings to the current Windows 11 user on x64 and ARM64.

1. Extract the release ZIP. Run `Measure.cmd` to record memory usage.
2. Run `Apply.cmd` from your normal account. On first use it downloads rustyfiles 1.3.5 and Argus 0.10.0 from their official releases and verifies each installer’s SHA-256. Run it again to retry a failed installation.
3. Sign out and back in. Compare memory after the same idle interval with the same apps open. To compare frame rates, repeat the same in-game benchmark with identical graphics settings.

| Change | Effect |
| --- | --- |
| Enable Game Mode and disable Game DVR capture | Gives games Windows gaming priority and turns off Windows game recording. |
| Disable transparency and taskbar animations | Reduces desktop visual effects. |
| Restrict supported Store apps in the background | May delay notifications. Some Windows builds and apps ignore this setting. |
| Disable Edge startup boost | Reduces browser preloading at sign-in. The first browser window may take longer to open. |
| Disable Edge background mode | Background extensions and apps can stop after the last Edge window closes. |

Run `Restore.cmd` and sign in again to restore saved values from before the first application. Upgrades preserve existing backups and capture newly introduced settings. To remove either installed program, use Windows Settings → Apps. Defender, Firewall and Windows Update keep their existing configuration. Any RAM or FPS improvement depends on the workload.

## العربية

رشيق 11 يضبط إعدادات الألعاب ونشاط الخلفية لحسابك في ويندوز 11 على أجهزة x64 وARM64.

1. فكّ ضغط حزمة الإصدار وشغّل `Measure.cmd` لتسجيل استهلاك الرام.
2. شغّل `Apply.cmd` من حسابك العادي. عند أول تشغيل ينزّل rustyfiles 1.3.5 وArgus 0.10.0 من إصداراتهما الرسمية ويتحقق من بصمة SHA-256 لكل مثبت. إذا تعذّر التثبيت، شغّله مرة ثانية.
3. سجّل الخروج وادخل مجددًا. قارن الرام بعد نفس مدة الانتظار وبنفس التطبيقات المفتوحة. لقياس الفريمات كرّر اختبار اللعبة بنفس المشهد وإعدادات الرسوم.

| التعديل | أثره |
| --- | --- |
| تفعيل وضع الألعاب وتعطيل تسجيل اللعب | يفعّل أولوية الألعاب في ويندوز ويوقف تسجيل المقاطع عبر Game DVR. |
| إيقاف الشفافية وحركة شريط المهام | يخفف المؤثرات البصرية لسطح المكتب. |
| تقييد نشاط تطبيقات المتجر في الخلفية | قد تتأخر الإشعارات. يعتمد تطبيق الإعداد على نسخة ويندوز والتطبيق. |
| إيقاف التحميل المسبق لـ Edge | يقلّل تشغيل المتصفح عند تسجيل الدخول. قد يستغرق فتح أول نافذة وقتًا أطول. |
| إيقاف وضع الخلفية في Edge | قد تتوقف تطبيقات المتصفح وإضافاته الخلفية عند إغلاق آخر نافذة. |

للتراجع شغّل `Restore.cmd` ثم سجّل الدخول مجددًا. تحتفظ الترقية بنسختك الاحتياطية وتضيف إليها القيم الأصلية للإعدادات الجديدة. يمكنك إزالة البرنامجين من إعدادات التطبيقات في ويندوز. يحتفظ Defender والجدار الناري وتحديثات ويندوز بإعداداتها الحالية. يختلف أثر التويك على استهلاك الرام والفريمات حسب البرامج واللعبة.

## References · المراجع

- [Microsoft Edge startup boost policy](https://learn.microsoft.com/en-us/deployedge/microsoft-edge-policies/startupboostenabled)
- [Microsoft Edge background mode policy](https://learn.microsoft.com/en-us/deployedge/microsoft-edge-policies/backgroundmodeenabled)
- [rustyfiles 1.3.5](https://github.com/gelenmedya/rustyfiles/releases/tag/v1.3.5)
- [Argus 0.10.0](https://github.com/Ray-lea/Argus/releases/tag/v0.10.0)
