import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nexus_duel/app/app.dart';

void bootstrap() => runApp(const ProviderScope(child: NexusDuelApp()));
