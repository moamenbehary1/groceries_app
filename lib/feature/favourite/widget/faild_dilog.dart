import 'package:flutter/material.dart';

class OrderFailedDialog extends StatelessWidget {
  const OrderFailedDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      child: Container(
        width: 364,
        height: 601.9336547,

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Color(0xFF3296F3), width: 1.5),
        ),

        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25),

            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close, size: 30, color: Color(0xFF191725)),
                  ),
                ),

                SizedBox(height: 10),

                Image.asset(
                  'assets/Image/image 13.png',
                  width: 240,
                  height: 240,
                  fit: BoxFit.contain,
                ),

                SizedBox(height: 20),

                Text(
                  'Oops! Order Failed',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF191725),
                  ),
                ),

                SizedBox(height: 12),

                Text(
                  'Something went terribly wrong.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Color(0xFF888888)),
                ),

                Spacer(),

                SizedBox(
                  width: double.infinity,
                  height: 60,

                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF55B47B),
                      foregroundColor: Colors.white,
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(19),
                      ),
                    ),

                    child: Text(
                      'Please Try Again',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 8),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Back to home',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF191725),
                    ),
                  ),
                ),

                SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
