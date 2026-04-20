# Passing and Returning Data in Flutter

هذا المشروع هو تطبيق عملي متقدم لمفهوم التنقل (Navigation) في إطار عمل Flutter، ويوضح كيفية تمرير البيانات من شاشة إلى أخرى واستقبال استجابة عند العودة.

## بيانات الطالب
**الاسم:** أسامة عبدالجليل حمود أحمد  
**القسم:** تقنية المعلومات (IT)  
**الكلية:** كلية الهندسة وتكنولوجيا المعلومات - جامعة تعز

## وصف المشروع
يوضح التطبيق آلية عمل الـ Navigator مع البيانات (Data Passing) من خلال:
1. **ProductListScreen:** ترسل اسم المنتج ("Laptop Pro") باستخدام `Navigator.push()` وتنتظر النتيجة باستخدام `await`.
2. **ProductDetailsScreen:** تستقبل اسم المنتج وتعرضه. عند الضغط على زر المفضلة، تستخدم `Navigator.pop()` لإرجاع رسالة تأكيد.
3. **التغذية الراجعة (Feedback):** تظهر رسالة التأكيد ("Added to favorites ❤️") للمستخدم عبر `SnackBar` باللون الأخضر.

## مخرجات التنفيذ (Screenshots)
توضح الصور واجهة التطبيق وحالة التنقل وتمرير البيانات:

<p align="center">
  <img src="screenshots/1.jpg" width="300" title="قائمة المنتجات">
  <img src="screenshots/2.jpg" width="300" title="شاشة التفاصيل">
  <img src="screenshots/3.jpg" width="300" title="رسالة الإضافة للمفضلة">
</p>
