
import 'package:flutter/cupertino.dart';

import 'curved_edges.dart';

class ExCurvedEdgeWidget extends StatelessWidget {
  ExCurvedEdgeWidget({super.key, this.child});

  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return ClipPath(clipper: ExCustomCurvedEdges(), child: child);
  }
}
