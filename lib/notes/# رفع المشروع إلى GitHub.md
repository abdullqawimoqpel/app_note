# رفع المشروع إلى GitHub

المستودع الهدف: https://github.com/abdullqawimoqpel/app_note

خطوات سريعة:

- افتح PowerShell في جذر المشروع.
- شغّل السكربت لأتمتة الإضافة والدفع:
  - .\scripts\push-to-github.ps1
  - أو لتحديد رابط آخر: .\scripts\push-to-github.ps1 -RepoUrl "https://github.com/your/name.git"
- إذا ظهر خطأ بوجود remote باسم upstream عند إعادة التسمية، شغّل:
  - .\scripts\fix-git-remote.ps1

ملاحظات:

- تأكّد من وجود git مثبت وفي PATH.
- لا تستخدم force push إلا إذا كنت متأكدًا.
