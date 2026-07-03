import 'package:flutter/material.dart';
import 'package:quick_fix/screens/request_confirmed_screen.dart';
import 'package:quick_fix/widgets/custom_next_button.dart';
import 'package:quick_fix/widgets/subtitle.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _detailsController = TextEditingController();
  String _selectedService = 'Electricity';
  String _selectedTime = 'Today';

  @override
  void dispose() {
    _detailsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'QuickFix',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),

              Text(
                'Maintenance in minutes',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff6B6B6B),
                ),
              ),
              const SizedBox(height: 28),
              Subtitle(text: 'Select Service'),
              const SizedBox(height: 16),
              // استخدام الـ Custom Service Container
              CustomServiceContainer(
                title: 'Electricity',
                isSelected: _selectedService == 'Electricity',
                onTap: () => setState(() => _selectedService = 'Electricity'),
              ),
              const SizedBox(height: 16),

              CustomServiceContainer(
                title: 'Plumbing',
                isSelected: _selectedService == 'Plumbing',
                onTap: () => setState(() => _selectedService = 'Plumbing'),
              ),
              const SizedBox(height: 16),

              CustomServiceContainer(
                title: 'AC Repair',
                isSelected: _selectedService == 'AC Repair',
                onTap: () => setState(() => _selectedService = 'AC Repair'),
              ),
              const SizedBox(height: 32),

              Subtitle(text: 'Your Details'),
              const SizedBox(height: 16),

              // استخدام الـ Custom TextField
              CustomTextField(
                controller: _detailsController,
                hintText: 'Full Name',
              ),
              const SizedBox(height: 12),

              CustomTextField(
                controller: _detailsController,
                hintText: 'Phone Number',
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _detailsController,
                hintText: 'Your Address',
              ),
              const SizedBox(height: 32),
              Subtitle(text: 'Preferred Time'),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomPreferredTime(
                    time: 'Today',
                    isSelected: _selectedTime == 'Today',
                    onTap: () => setState(() => _selectedTime = 'Today'),
                  ),
                  const SizedBox(width: 12),
                  CustomPreferredTime(
                    time: 'Tomorrow',
                    isSelected: _selectedTime == 'Tomorrow',
                    onTap: () => setState(() => _selectedTime = 'Tomorrow'),
                  ),
                  const SizedBox(width: 12),
                  CustomPreferredTime(
                    time: 'Within 3 Days',
                    isSelected: _selectedTime == 'Within 3 Days',
                    onTap: () =>
                        setState(() => _selectedTime = 'Within 3 Days'),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // استخدام الـ Custom Button وتمرير النص والشاشة التالية له
              CustomNextButton(
                buttonText: 'Confirm Request',
                nextScreen: RequestConfirmedScreen(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 2. الـ Custom Widgets المنفصلة ---

// الـ Widget الخاص باختيار الخدمة
class CustomServiceContainer extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const CustomServiceContainer({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        height: 60,
        width: 160,
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 22),
        decoration: BoxDecoration(
          color: Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Color(0xff005088) : Color(0xffE2E8F0),
            width: 2,
          ),
        ),
        child: Center(
          child: isSelected
              ? Stack(
                  children: [
                    // 1. النص الخلفي: يمثل الحد الخارجي باللون #005088
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                            FontWeight.w700, // وورد عريض في حالة الاختيار
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth =
                              1.0 // يمكنكِ تعديل سمك الحد من هنا
                          ..color = const Color(0xFF005088), // لون الحد المطلوب
                      ),
                    ),
                    // 2. النص الأمامي: لون النص الداخلي الأساسي
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff1E293B), // اللون الأساسي للنص
                      ),
                    ),
                  ],
                )
              : Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400, // وزن عادي في الحالة الطبيعية
                    color: Color(0xff1E293B),
                  ),
                ),
        ),
      ),
    );
  }
}

// الـ Widget الخاص بحقل النص
class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 355,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        maxLines: 1,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Color(0xff94A3B8),
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          contentPadding: const EdgeInsets.all(16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }
}

// الـ Widget الخاص باختيار الوقت المفضل
class CustomPreferredTime extends StatelessWidget {
  final String time;
  final bool isSelected;
  final VoidCallback onTap;

  const CustomPreferredTime({
    super.key,
    required this.time,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xffE0F2FE) : Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Color(0xffE2E8F0) : Color(0xffFFFFFF),
          ),
        ),
        child: Text(
          time,
          style: TextStyle(
            color: isSelected ? Color(0xff005088) : Color(0xff000000),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// الـ Widget الخاص بزر الانتقال (مخصص النص والشاشة)
