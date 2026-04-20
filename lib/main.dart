import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Passing and Returning Data',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ProductListScreen(), // نبدأ من شاشة قائمة المنتجات
    );
  }
}

// ----------------------------------------------------
// الشاشة الأولى: Product List Screen
// ----------------------------------------------------
class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product List Screen'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: ElevatedButton(
          // 1. أضفنا (async) لأننا سننتظر بيانات قادمة من المستقبل (الشاشة الثانية)
          onPressed: () async {
            
            // 2. نستخدم (await) مع Navigator.push لانتظار النتيجة
            // ونمرر اسم المنتج (Laptop Pro) عبر المُنشئ (Constructor)
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProductDetailsScreen(productName: 'Laptop Pro'),
              ),
            );

            // 3. بعد العودة، نتحقق أن النتيجة ليست فارغة ونعرضها في SnackBar
            // (context.mounted) للتأكد من أن الشاشة ما زالت موجودة قبل عرض الرسالة
            if (result != null && context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(result.toString()), // نعرض النتيجة هنا
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 2),
                ),
              );
            }
          },
          child: const Text('View "Laptop Pro" Details'),
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// الشاشة الثانية: Product Details Screen
// ----------------------------------------------------
class ProductDetailsScreen extends StatelessWidget {
  // 4. نقوم بتعريف المتغير الذي سيستقبل البيانات (اسم المنتج)
  final String productName;

  // نطلب هذه البيانات بشكل إجباري (required) عند فتح هذه الشاشة
  const ProductDetailsScreen({super.key, required this.productName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details Screen'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 5. نعرض البيانات التي استقبلناها في الشاشة
            Text(
              'Product: $productName',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            
            ElevatedButton(
              onPressed: () {
                // 6. عند الضغط للعودة، نضع النتيجة كمتغير ثاني داخل دالة pop
                Navigator.pop(context, 'Added to favorites ❤️');
              },
              child: const Text('Add to Favorites'),
            ),
          ],
        ),
      ),
    );
  }
}