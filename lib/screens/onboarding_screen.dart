import 'package:flutter/material.dart';
import 'home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onFinish;
  OnboardingScreen({required this.onFinish});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int page = 0;

  void next() {
    if (page < 2) {
      _controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(onToggleTheme: widget.onFinish),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (i) => setState(() => page = i),
              children: [
                _page(Icons.edit, "บันทึกรายรับรายจ่าย"),
                _page(Icons.search, "ค้นหาและจัดการง่าย"),
                _page(Icons.check_circle, "พร้อมใช้งาน"),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: next,
              child: Text(page == 2 ? "เริ่มใช้งาน" : "ถัดไป"),
            ),
          )
        ],
      ),
    );
  }

  Widget _page(IconData icon, String text) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80),
          SizedBox(height: 20),
          Text(text, style: TextStyle(fontSize: 22)),
        ],
      ),
    );
  }
}
