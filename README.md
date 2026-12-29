# Ramiq11 | رشيق 11

[Download from Releases · تحميل الإصدار](https://github.com/duskvein1/Ramiq11/releases/latest)

## OneDrive · إزالة OneDrive

**Apply.cmd removes the OneDrive desktop sync client by default.** For removal alone, run `RemoveOneDrive.cmd`. Finish pending uploads first. Download any online-only files you want to open offline. Removal stops syncing, including synced Desktop and Documents folders. Cloud files remain accessible on OneDrive online. A machine-wide installation may prompt for administrator approval and removal affects other users. To resume sync, reinstall Microsoft OneDrive and sign in. Restore.cmd restores tweak settings only. The optional upload limit in GameSession.cmd applies only while the client is installed.

**يشيل Apply.cmd تطبيق مزامنة OneDrive تلقائيًا.** للحذف وحده شغّل `RemoveOneDrive.cmd`. انتظر اكتمال أي رفع معلّق، ونزّل الملفات اللي تحتاج تفتحها بدون إنترنت. تتوقف المزامنة بما فيها سطح المكتب والمستندات إذا كانت مربوطة بالحساب. ملفات السحابة تظل متاحة على موقع OneDrive. إذا كان التثبيت لكل مستخدمي الجهاز، قد يطلب ويندوز صلاحية مسؤول وتشمل الإزالة بقية المستخدمين. لاستئناف المزامنة أعد تثبيت Microsoft OneDrive وسجّل الدخول. يرجع Restore.cmd إعدادات التويك فقط.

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

## Profiles · مجموعات التعديل

`Apply.cmd` applies the first four groups and runs the first-use installers. With `Customize.cmd`, type **y** for each group you want to apply. Skipping a group keeps its current values. Customize runs settings only. `Restore.cmd` restores all saved groups. Some suggestions and shell preferences depend on your Windows build.

يشغّل `Apply.cmd` أول أربع مجموعات ويثبّت البرنامجين عند أول استخدام. للتخصيص افتح `Customize.cmd` وأدخل **y** أمام المجموعة المطلوبة. تجاوز المجموعة يُبقي إعدادها الحالي. التخصيص يغيّر الإعدادات فقط، و`Restore.cmd` يستعيد القيم المحفوظة لكل المجموعات. تختلف بعض اقتراحات ويندوز وتفضيلات الواجهة حسب إصدار النظام.

| Group | What it changes | التغيير |
| --- | --- | --- |
| Gaming | Game Mode and game capture | تفعيل وضع الألعاب وإيقاف تسجيل اللعب |
| Background | Store apps, Edge preloading and background mode, automatic restart of eligible apps after sign-in | تقييد خلفية تطبيقات المتجر وEdge وإيقاف إعادة فتح التطبيقات المؤهلة تلقائيًا عند الدخول |
| Desktop | Transparency, taskbar animations, Task View button and taskbar search box. Win+Tab and Win+S still work. | تقليل المؤثرات وإخفاء زر عرض المهام ومربع البحث. تقدر تستخدم Win+Tab وWin+S |
| Suggestions | Explorer promotions, Start recommendations, tips, welcome content, suggested app installs and setup reminders | تقليل عروض المستكشف وتوصيات ابدأ والتلميحات ومحتوى الترحيب وتثبيت التطبيقات المقترحة وتذكيرات الإعداد |
| Privacy | Advertising ID, tailored experiences and implicit typing and ink learning | إيقاف معرّف الإعلانات والتجارب المخصصة والتعلّم الضمني من الكتابة والقلم |
| Explorer | Show file extensions, open This PC, hide recent files and frequent folders from Home | إظهار امتدادات الملفات وفتح هذا الكمبيوتر وإخفاء الملفات الأخيرة والمجلدات المتكررة من الرئيسية |

`Measure.cmd` also lists the ten processes with the largest working sets. Shared memory can appear in more than one row.

يعرض `Measure.cmd` أيضًا أعلى عشر عمليات بحسب الذاكرة المقيمة. قد تظهر الصفحات المشتركة في أكثر من عملية.

## Game session · جلسة اللعب

Open `GameSession.cmd`. Options 1–3 test latency and manage a temporary 1 Mbps outbound limit for OneDrive.exe. Run as administrator only for options 2 and 3. The limit expires at restart. Compare the same game server while OneDrive is uploading. Some servers filter ICMP. Game telemetry gives a better view of actual match latency.

شغّل `GameSession.cmd`. الخيار 1 يقيس البنق وفقد الحزم إلى عنوان سيرفر تختاره. الخيار 2 يحدّ رفع OneDrive إلى 1 ميغابت/ثانية حتى ما يزاحم اللعبة إذا كان الرفع عندك مشغولًا. الخيار 3 يلغي الحد، ويزول أيضًا بعد إعادة التشغيل. شغّل الملف كمسؤول للخيارين 2 و3 فقط. كرّر القياس على نفس السيرفر أثناء الرفع وقارن ببنق اللعبة؛ بعض السيرفرات تحجب ICMP.

Options 4 and 5 apply and restore **NVIDIA Digital Vibrance** on the selected NVIDIA-driven display using the installed 64-bit driver. The preset uses 30% of the available range above neutral. Use it in SDR. Select the same display for restore before rearranging screens. HDR, brightness and gamma keep their current values. For a supported game, enable NVIDIA Reflex in the game's graphics settings to reduce render latency.

الخيار 4 يرفع تشبّع الألوان من تعريف NVIDIA للشاشة المختارة بمقدار 30٪ من المسافة بين القيمة المحايدة والقصوى. استخدمه في SDR، واختر 5 على الشاشة نفسها لاسترجاع لونك الأصلي قبل تغيير ترتيب الشاشات. يتطلب تعريف NVIDIA يدعم التحكم بألوان تلك الشاشة. يعطي ألوانًا أغنى، أما عمق السواد فيعتمد على لوحة الشاشة. وفي الألعاب الداعمة تقدر تفعّل NVIDIA Reflex من داخل اللعبة لتقليل تأخر الاستجابة للرسم.

## References · المراجع

- [Microsoft Edge startup boost policy](https://learn.microsoft.com/en-us/deployedge/microsoft-edge-policies/startupboostenabled)
- [Microsoft Edge background mode policy](https://learn.microsoft.com/en-us/deployedge/microsoft-edge-policies/backgroundmodeenabled)
- [rustyfiles 1.3.5](https://github.com/gelenmedya/rustyfiles/releases/tag/v1.3.5)
- [Argus 0.10.0](https://github.com/Ray-lea/Argus/releases/tag/v0.10.0)

- [Win11Debloat feature list](https://github.com/Raphire/Win11Debloat#features)
- [WinUtil tweak catalog](https://github.com/ChrisTitusTech/winutil/blob/main/config/tweaks.json)
- [Optimizer feature list](https://github.com/hellzerg/optimizer)
