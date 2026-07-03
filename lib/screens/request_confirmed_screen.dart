import 'package:flutter/material.dart';
import 'package:quick_fix/screens/home_screen.dart';
import 'package:quick_fix/widgets/custom_next_button.dart';

class RequestConfirmedScreen extends StatelessWidget {
  const RequestConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24.0,
            vertical: 16.0,
          ), // حواف عامة للشاشة
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- القسم العلوي: الهيدر ---
              const Text(
                'QuickFix',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              const Text(
                'Maintenance in minutes',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff6B6B6B),
                ),
              ),

              // هذا الـ Spacer يدفع محتوى التأكيد إلى المنتصف
              const Spacer(),

              // --- القسم الأوسط: محتوى التأكيد (تم إلغاء الـ Padding الداخلي والـ Center لعدم الحاجة لهما) ---
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // تدرج في محاذاة عناصر التأكيد لتكون بالمنتصف أفقياً
                  Center(
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: const BoxDecoration(
                        color: Color(0xFF005088),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 45,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Request Confirmed!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Your maintenance request has been sent successfully. Our team will contact you shortly.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF99A0AB),
                      height: 1.4,
                    ),
                  ),
                ],
              ),

              // هذا الـ Spacer الثاني يدفع الزر إلى الأسفل تماماً ويحافظ على تمركز المحتوى الأوسط
              const Spacer(),

              // --- القسم السفلي: الزر ملتصق بالأسفل ---
              CustomNextButton(
                buttonText: 'Back to Home',
                nextScreen: const HomeScreen(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
