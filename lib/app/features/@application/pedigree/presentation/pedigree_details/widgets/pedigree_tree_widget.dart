import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:birds_mobile/app/features/@application/pedigree/domain/models/pedigree_node.dart';
import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_details/widgets/pedigree_node_widget.dart';

class PedigreeTreeWidget extends StatelessWidget {
  final PedigreeNode rootNode;

  const PedigreeTreeWidget({
    super.key,
    required this.rootNode,
  });

  @override
  Widget build(BuildContext context) {
    final layout = _calculateLayout(rootNode);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: _buildTreeBranch(rootNode, layout),
      ),
    );
  }

  _TreeLayoutInfo _calculateLayout(PedigreeNode node) {
    const nodeHeight = 110.0;
    const verticalGap = 24.0;

    final hasValidSire = node.sire != null && (node.sire!.id != 0 || node.sire!.ringNumber.isNotEmpty);
    final hasValidDam = node.dam != null && (node.dam!.id != 0 || node.dam!.ringNumber.isNotEmpty);

    if (!hasValidSire && !hasValidDam) {
      return _TreeLayoutInfo(
        totalHeight: nodeHeight,
        nodeCenterY: nodeHeight / 2,
      );
    }

    _TreeLayoutInfo? sireLayout;
    _TreeLayoutInfo? damLayout;

    if (hasValidSire) sireLayout = _calculateLayout(node.sire!);
    if (hasValidDam) damLayout = _calculateLayout(node.dam!);

    double sireHeight = sireLayout?.totalHeight ?? 0;
    double damHeight = damLayout?.totalHeight ?? 0;
    double gapHeight = (hasValidSire && hasValidDam) ? verticalGap : 0;

    double totalHeight = sireHeight + gapHeight + damHeight;

    // Minimum height must accommodate the node itself
    if (totalHeight < nodeHeight) {
      totalHeight = nodeHeight;
    }

    double nodeCenterY;
    if (hasValidSire && hasValidDam) {
      // Center relative to sire's node and dam's node
      double sireCenterY = sireLayout!.nodeCenterY;
      double damCenterY = sireHeight + verticalGap + damLayout!.nodeCenterY;
      nodeCenterY = (sireCenterY + damCenterY) / 2;
    } else if (hasValidSire) {
      nodeCenterY = sireLayout!.nodeCenterY;
    } else {
      nodeCenterY = damLayout!.nodeCenterY;
    }

    return _TreeLayoutInfo(
      totalHeight: totalHeight,
      nodeCenterY: nodeCenterY,
      sireLayout: sireLayout,
      damLayout: damLayout,
    );
  }

  Widget _buildTreeBranch(PedigreeNode node, _TreeLayoutInfo layout) {
    return Builder(builder: (context) {
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      final hasValidSire = layout.sireLayout != null;
      final hasValidDam = layout.damLayout != null;
      final hasAnyParent = hasValidSire || hasValidDam;

      // Current Node
      final currentNode = PedigreeNodeWidget(node: node);

      // Parents Column
      Widget parentsColumn = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasValidSire) _buildTreeBranch(node.sire!, layout.sireLayout!),
          if (hasValidSire && hasValidDam) const Gap(24),
          if (hasValidDam) _buildTreeBranch(node.dam!, layout.damLayout!),
        ],
      );

      return SizedBox(
        height: layout.totalHeight,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Root node positioned at its calculated Y
            Padding(
              padding: EdgeInsets.only(top: layout.nodeCenterY - 55), // 55 is half of nodeHeight (110)
              child: currentNode,
            ),

            if (hasAnyParent) ...[
              // Connector
              _TreeConnector(
                layout: layout,
                isRtl: isRtl,
              ),
              // Parents branch
              parentsColumn,
            ],
          ],
        ),
      );
    });
  }
}

class _TreeLayoutInfo {
  final double totalHeight;
  final double nodeCenterY;
  final _TreeLayoutInfo? sireLayout;
  final _TreeLayoutInfo? damLayout;

  _TreeLayoutInfo({
    required this.totalHeight,
    required this.nodeCenterY,
    this.sireLayout,
    this.damLayout,
  });
}

class _TreeConnector extends StatelessWidget {
  final _TreeLayoutInfo layout;
  final bool isRtl;

  const _TreeConnector({
    required this.layout,
    required this.isRtl,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      child: CustomPaint(
        painter: _ConnectorPainter(
          layout: layout,
          isRtl: isRtl,
        ),
      ),
    );
  }
}

class _ConnectorPainter extends CustomPainter {
  final _TreeLayoutInfo layout;
  final bool isRtl;

  _ConnectorPainter({
    required this.layout,
    required this.isRtl,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    final centerX = size.width / 2;
    final childSideX = isRtl ? size.width : 0.0;
    final parentSideX = isRtl ? 0.0 : size.width;

    final centerY = layout.nodeCenterY;

    // 1. Horizontal line from child (node) to center
    canvas.drawLine(
      Offset(childSideX, centerY),
      Offset(centerX, centerY),
      paint,
    );

    if (layout.sireLayout != null && layout.damLayout != null) {
      final sireY = layout.sireLayout!.nodeCenterY;
      final damY = layout.sireLayout!.totalHeight + 24 + layout.damLayout!.nodeCenterY;

      // Vertical line connecting parents
      canvas.drawLine(Offset(centerX, sireY), Offset(centerX, damY), paint);

      // Horizontal lines to parents
      canvas.drawLine(Offset(centerX, sireY), Offset(parentSideX, sireY), paint);
      canvas.drawLine(Offset(centerX, damY), Offset(parentSideX, damY), paint);
    } else if (layout.sireLayout != null) {
      final sireY = layout.sireLayout!.nodeCenterY;
      canvas.drawLine(Offset(centerX, centerY), Offset(centerX, sireY), paint);
      canvas.drawLine(Offset(centerX, sireY), Offset(parentSideX, sireY), paint);
    } else if (layout.damLayout != null) {
      final damY = layout.damLayout!.nodeCenterY;
      canvas.drawLine(Offset(centerX, centerY), Offset(centerX, damY), paint);
      canvas.drawLine(Offset(centerX, damY), Offset(parentSideX, damY), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
