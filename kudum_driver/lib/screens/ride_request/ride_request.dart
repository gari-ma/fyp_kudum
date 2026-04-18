import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kudum_driver/common/notifications.dart';
import 'package:kudum_driver/consts.dart';

import '../../providers/base_providers.dart';

class RideDetailsScreen extends ConsumerWidget {
  static const route = '/ride-details';

  const RideDetailsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold();
  }
}
