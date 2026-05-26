import 'package:flutter/cupertino.dart';

class PrimaryButtonWidget extends StatelessWidget {
  const PrimaryButtonWidget({
    required this.onPressed,
    required this.child,
    super.key,
  });

  final VoidCallback? onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60.0,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        pressedOpacity: 0.6,
        borderRadius: BorderRadius.circular(30.0),
        disabledColor: const Color(0xff4f4f4b).withAlpha(120),
        color: const Color(0xff4f4f4b),
        onPressed: onPressed,
        child: DefaultTextStyle(
          style: const TextStyle(
            fontSize: 18,
            color: Color.fromRGBO(250, 247, 240, 1.0),
            fontWeight: .w600,
          ),
          child: child,
        ),
      ),
    );
  }
}
