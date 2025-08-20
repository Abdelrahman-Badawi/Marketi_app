import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpTimerWidget extends StatefulWidget {
  const OtpTimerWidget({super.key});

  @override
  State<OtpTimerWidget> createState() => _OtpTimerWidgetState();
}

class _OtpTimerWidgetState extends State<OtpTimerWidget> {
  int _start = 60; // عدد الثواني
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _start = 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
  if (_start == 0) {
    timer.cancel();
  } else {
    if (mounted) {
      setState(() {
        _start--;
      });
    }
  }
});

  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _start > 0
        ? Text(
            "00:${_start.toString().padLeft(2, '0')}",
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          )
        : GestureDetector(
            onTap: () {
              // هنا تعمل إعادة إرسال الكود
              startTimer();
            },
            child: Text(
              "Resend Code",
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.blue,
                decoration: TextDecoration.underline,
              ),
            ),
          );
  }
}
