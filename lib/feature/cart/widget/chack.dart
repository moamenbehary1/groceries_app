import 'package:flutter/material.dart';
import 'package:groceries_app/feature/cart/widget/succes_order.dart';

void showCheckoutSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withOpacity(0.35),
    builder: (context) => const CheckoutBottomSheet(),
  );
}

class CheckoutBottomSheet extends StatelessWidget {
  const CheckoutBottomSheet({super.key});
  static const double sheetHeight = 0.60;
  @override
  Widget build(BuildContext context) {
    final Color green = const Color(0xFF55B47B);
    final Color textColor = const Color(0xFF242631);
    final Color grey = const Color(0xFF999999);

    return FractionallySizedBox(
      heightFactor: sheetHeight,
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFFF9FAFA),
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(23, 20, 23, 24),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Checkout',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.close, color: textColor),
                    ),
                  ],
                ),

                const Divider(color: Color(0xFFECECEC)),

                checkoR('Delivery', 'Select Method', grey, textColor),

                const Divider(height: 1, color: Color(0xFFECECEC)),

                checkoR('Payment', '🇹🇼', grey, textColor),

                const Divider(height: 1, color: Color(0xFFECECEC)),

                checkoR('Promo Code', 'Pick discount', grey, textColor),

                const Divider(height: 1, color: Color(0xFFECECEC)),

                checkoR('Total Cost', '\$13.97', grey, textColor),

                const Divider(height: 1, color: Color(0xFFECECEC)),

                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(color: grey, fontSize: 11, height: 1.6),
                      children: const [
                        TextSpan(
                          text: 'By placing an order you agree to our\n',
                        ),
                        TextSpan(
                          text: 'Terms And Conditions',
                          style: TextStyle(
                            color: Color(0xFF242631),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 49,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return OrderSuccessScreen();
                          },
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: green,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    child: const Text(
                      'Place Order',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget checkoR(
    String title,
    String value,
    Color grey,
    Color textColor,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: grey,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right, color: textColor, size: 20),
        ],
      ),
    );
  }
}
