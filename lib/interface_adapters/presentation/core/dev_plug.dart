import 'package:flutter/material.dart';

import '../../../frameworks/ui/core/theme/app_styles.dart';

class DevPlug extends StatelessWidget {
  const DevPlug({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Feature is under development',
        style: AppStyles.baseTextStyle.copyWith(
          fontSize: 30,
          color: Colors.black,
          fontWeight: .w400,
        ),
        textAlign: .center,
      ),
    );
  }
}
