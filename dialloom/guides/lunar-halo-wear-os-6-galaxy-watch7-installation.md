# Install Lunar Halo Motion v2.0 on Wear OS 6 — English + عربي

**Free official DialLoom Studio buyer quick-start guide.** This is for the **existing Lunar Halo Motion 60 Stars v2.0** product only, not any newer experimental WFF2 builds. Updated 4 December 2026.

**Quick links:** [Lunar Halo product on Payhip](https://payhip.com/b/VFvjN?utm_source=github&utm_medium=free_guide&utm_campaign=dialloom_lunar_install_en_ar) · [Seven real visual previews](../GALLERY.md) · [Telegram help bot](https://t.me/DialLoomStudioBot?start=faces) · [Original free TXT copy in Telegram](https://t.me/DialLoomWatchFaces/19)

## ENGLISH

### What does the paid download contain?

The existing Lunar Halo Motion 60 Stars v2.0 product ZIP was verified against an actual **Payhip buyer-library download on 21 November 2026**, and contained:

- `LunarHalo_Motion_60Stars_v2.0_WearOS6.apk`
- `INSTALL_CUSTOMIZE_EN_AR.txt`
- `DEJAVU_FONT_LICENSE.txt`

**Check the seller product page for today's availability, price, and license terms.** This article contains **no paid APK, ZIP, or license**.

### Compatibility

Requires **Wear OS 6 (API 36) or a compatible later system**. Tested on **Samsung Galaxy Watch 7 running Wear OS 6**; other models and later versions have not been individually verified. This is a **manual ADB sideload**, not a one-tap Google Play Store installation.

### Optional free Windows guided installer

For buyers who prefer fewer manual commands, DialLoom offers an **open-source PowerShell helper**:

[**View and download the Lunar Halo Windows installation helper**](../tools/Install-DialLoom-LunarHalo-Windows-V2.ps1)

This helper is **not the paid APK**, doesn't download a watch face, and doesn't replace the original Payhip checkout. It validates the **SHA-256 of the approved v2.0 APK** before any ADB pairing, connects only to your specified Galaxy Watch, and asks you to type \`INSTALL\` before changing your watch. Pairing information and the one-time code stay on your own PC. No personal purchase credentials are required.

Save the raw \`.ps1\` file beside the APK you extracted from the legitimately purchased ZIP. Inspect the readable source first. In PowerShell, from that folder, run:

\`\`\`powershell
powershell.exe -NoProfile -File .\Install-DialLoom-LunarHalo-Windows-V2.ps1
\`\`\`

Use an existing installation of **official Google ADB Platform Tools**. You'll still need to enable Wireless debugging, read your watch's pairing and connection ports, and enter the pairing code privately. The helper can't guarantee installation on any other watch model or OS version. Do not run scripts from unknown download sources. If you prefer manual installation, follow the steps below.

### Installation on Windows

1. After legitimately purchasing the product, download your ZIP from your Payhip receipt/library, then **extract it** to a folder on your Windows computer.
2. Download the official [Android SDK Platform Tools](https://developer.android.com/tools/releases/platform-tools) from Google. Use its `adb` executable, or add its folder to your PATH.
3. On your own watch, open **Settings → Developer options → Wireless debugging**. If Developer options are not visible, enable them using your watch's software information / build-number settings. Turn Wireless debugging on.
4. In the watch's Wireless debugging screen, use the option to **pair a new device**. The watch will show an IP address, **pairing port**, and one-time **pairing code**. Keep these values private.
5. In PowerShell, with `adb` accessible, pair using the exact temporary IP and port displayed by *your watch*. Enter the pairing code only into your own PowerShell prompt:

   ```powershell
   adb pair WATCH_PAIRING_IP:PAIRING_PORT
   ```

6. On the watch, find the **wireless-debug connection address and port**. The **connection port can differ from the pairing port**. Connect and confirm:

   ```powershell
   adb connect WATCH_DEBUG_IP:DEBUG_PORT
   adb devices
   ```

7. In PowerShell, navigate to the folder where you extracted the paid APK, then install the actual file:

   ```powershell
   adb install -r LunarHalo_Motion_60Stars_v2.0_WearOS6.apk
   ```

8. On the watch, open the watch-face picker and select **Lunar Halo Motion**. Long-press the face to access **Customize**. The verified v2.0 package includes English/Arabic digits, 12/24-hour time, clock/halo/background colors and halo motion preferences. Stars animate in the active face; AOD is reduced.
9. **Turn Wireless debugging OFF** after installation for privacy, security and battery life.

### Troubleshooting

- **No receipt or download:** Check the email entered at Payhip checkout and your spam/promotions folder. See [Payhip's order-file help](https://help.payhip.com/article/379-did-not-receive-files-or-orders).
- **`adb devices` shows no watch:** Recheck the watch's wireless debugging state, Wi-Fi connectivity, watch-specific address/port and whether pairing succeeded.
- **More than one device:** Specify the intended device using `adb -s DEVICE_SERIAL ...` to avoid affecting a different Android device.
- **An update fails:** Don't remove the previous working watch-face installation just to force an upgrade. Preserve your existing purchase and ask for help through the [DialLoom Telegram bot](https://t.me/DialLoomStudioBot?start=faces).
- **Never post publicly** your pairing code, customer email, order identifiers, login passwords, screenshots of private settings, or developer tokens.

Official references: [Google — Debug Wear OS over Wi-Fi](https://developer.android.com/training/wearables/get-started/debug-wifi), [Google — Android Debug Bridge](https://developer.android.com/tools/adb).

---

## العربي — تثبيت Lunar Halo Motion على ساعات Wear OS 6

**ده دليل مجاني للتثبيت فقط، مش تحميل لملف APK مدفوع.** الدليل خاص بنسخة **Lunar Halo Motion v2.0** الموجودة بالفعل على Payhip، وليس نسخ الواجهات الجديدة التي ما زالت تحت الاختبار.

### المنتج والتوافق

ملف ZIP القديم اتراجع من مكتبة مشتري على Payhip بتاريخ **21 نوفمبر 2026**، وكان فيه ملف APK ودليل EN/AR وترخيص الخط. تتطلب الواجهة **Wear OS 6 (API 36) أو إصدارًا أحدث متوافقًا**. تم اختبارها على **Galaxy Watch 7 بنظام Wear OS 6**؛ ولم يتم التحقق من الطرازات الأخرى أو الإصدارات الأحدث بشكل منفرد. **التثبيت يدوي بـADB**، ومش عن طريق ضغطة واحدة من Google Play.

### مساعد تثبيت ويندوز مجاني (اختياري)

لو بتفضل تعليمات تفاعلية بدل كتابة كل أوامر ADB بإيدك، نزّل [**مساعد Lunar Halo لويندوز بصيغة PowerShell**](../tools/Install-DialLoom-LunarHalo-Windows-V2.ps1). الملف **مش فيه APK المدفوع** ومش بيحمل واجهة الساعة؛ لازم تكون اشتريت المنتج ونزلت ملفه الأصلي. المساعد بيتأكد من بصمة SHA-256 للـAPK، وبيطلب موافقة صريحة بكلمة `INSTALL` قبل التثبيت على ساعتك. كود الاقتران بتدخله على جهازك أنت فقط. راجع الكود قبل تشغيله، واحتفظ ببيانات ساعتك خاصة.

حط سكريبت `.ps1` بجانب الـAPK بعد فك الضغط، وشغّله من PowerShell باستخدام الأمر:

```powershell
powershell.exe -NoProfile -File .\Install-DialLoom-LunarHalo-Windows-V2.ps1
```

لسه محتاج أدوات ADB الأصلية من Google وتفعيل Wireless debugging وعمل اقتران لساعتك. ولو عايز تعمل كل خطوة يدويًا، كمل الخطوات الآتية.

### خطوات التثبيت

1. بعد الشراء من [صفحة Lunar Halo](https://payhip.com/b/VFvjN?utm_source=github&utm_medium=free_guide&utm_campaign=dialloom_lunar_install_en_ar)، نزّل ملف ZIP من مكتبة مشترياتك أو إيصال البريد الإلكتروني، وفك الضغط على الكمبيوتر.
2. نزّل أدوات [Android SDK Platform Tools الرسمية](https://developer.android.com/tools/releases/platform-tools) من Google وشغّل PowerShell في المجلد اللي فيه `adb`.
3. من ساعتك افتح **Developer Options → Wireless debugging**. لو خيارات المطور مش ظاهرة، فعّلها من معلومات إصدار نظام الساعة. اختار **Pair new device** وهتلاقي عنوان ومنفذ اقتران وكود مؤقت. ما تشاركش الكود ده مع حد.
4. نفّذ الأمر ده باستخدام العنوان والمنفذ اللي الساعة نفسها عرضتهم:

   ```powershell
   adb pair WATCH_PAIRING_IP:PAIRING_PORT
   ```

5. بعد الاقتران، استخدم **منفذ الاتصال** الظاهر في Wireless debugging؛ ممكن يكون مختلف عن منفذ الاقتران:

   ```powershell
   adb connect WATCH_DEBUG_IP:DEBUG_PORT
   adb devices
   ```

6. افتح PowerShell داخل مجلد الـAPK اللي فكّيت ضغطه، وثبّت النسخة المدفوعة:

   ```powershell
   adb install -r LunarHalo_Motion_60Stars_v2.0_WearOS6.apk
   ```

7. من الساعة اختار **Lunar Halo Motion** من قائمة الواجهات، واضغط مطولًا على الواجهة لفتح **Customize**. النسخة القديمة فيها اختيار أرقام عربية/إنجليزية، ووقت 12/24 ساعة، وألوان الساعة والهالة والخلفية، وتحكم في حركة الهالة. وضع AOD بيستخدم عرض أخف.
8. بعد ما تخلص **اقفل Wireless debugging**.

### لو واجهتك مشكلة

- راجع إيميل الشراء والرسائل غير المرغوبة لو رابط التنزيل مش ظاهر؛ أو شوف [دليل Payhip الرسمي](https://help.payhip.com/article/379-did-not-receive-files-or-orders).
- لو `adb devices` مش شايف الساعة، راجع عنوانها ومنفذها وحالة Wi-Fi والاقتران.
- ما تمسحش النسخة القديمة من واجهة ساعتك لمجرد إن تحديث جديد ما اشتغلش.
- للدعم افتح [بوت DialLoom](https://t.me/DialLoomStudioBot?start=faces).
- ما تنشرش كود الاقتران أو بيانات الشراء أو أي مفاتيح شخصية.

---

### Important distinction

Our [1/3/5 custom visual-design packages](https://payhip.com/b/ySkRq?utm_source=github&utm_medium=free_guide&utm_campaign=dialloom_visual_concepts) supply **visual artwork / PNG concepts only**, **NOT** installable APK watch faces. The other six newest builds have not yet been approved for retail. This guide cannot install those previews.

*Independent studio. Samsung, Galaxy Watch, Wear OS and Google Play are trademarks of their respective owners. DialLoom is not affiliated with Samsung or Google.*
