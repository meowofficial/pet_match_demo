import 'package:flutter/widgets.dart';

import '../../../../interface_adapters/presentation/core/update_streamable.dart';

class UpdateStreamBuilder extends StatelessWidget {
  const UpdateStreamBuilder({
    required this.updateStreamable,
    required this.builder,
    super.key,
  });

  final AsyncUpdateStreamable updateStreamable;
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      key: ValueKey(updateStreamable.asyncUpdateStream),
      stream: updateStreamable.asyncUpdateStream,
      builder: (context, _) {
        return builder(context);
      },
    );
  }
}
