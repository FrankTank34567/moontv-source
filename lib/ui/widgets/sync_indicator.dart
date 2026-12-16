import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../data/services/sync_service.dart';
import '../../di/providers.dart';
import '../../util/system_motion.dart';

class SyncIndicator extends ConsumerWidget {
  const SyncIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final syncState = ref.watch(syncStateProvider);
    return switch (syncState) {
      SyncState.idle => const SizedBox.shrink(),
      SyncState.syncing => const _AnimatedSyncIcon(),
      SyncState.done => Icon(
        Icons.cloud_done,
        color: AppColorScheme.statusAvailable,
        size: 18,
      ),
      SyncState.error => Icon(
        Icons.sync_problem,
        color: AppColorScheme.statusPending,
        size: 18,
      ),
    };
  }
}

class _AnimatedSyncIcon extends StatefulWidget {
  const _AnimatedSyncIcon();

  @override
  State<_AnimatedSyncIcon> createState() => _AnimatedSyncIconState();
}

class _AnimatedSyncIconState extends State<_AnimatedSyncIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  /// Null until the first [didChangeDependencies], so the first read always
  /// counts as a change and decides whether the spin ever starts.
  bool? _reduceMotion;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reduce Motion: this icon spins for as long as a sync runs, which is
    // repetitive animation with no end condition the viewer controls. The
    // icon itself already says "syncing", so it stays still and upright.
    // didChangeDependencies is always followed by build, so no setState.
    final reduce = systemReduceMotion(context);
    if (reduce == _reduceMotion) return;
    _reduceMotion = reduce;
    if (reduce) {
      _controller.stop();
      _controller.value = 0.0;
    } else {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      Icons.sync,
      color: AppColorScheme.onSurface.withValues(alpha: 0.7),
      size: 18,
    );
    if (_reduceMotion ?? false) return icon;
    return RotationTransition(turns: _controller, child: icon);
  }
}
