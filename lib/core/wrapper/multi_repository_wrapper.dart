import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/storage/secure_storage.dart';

/// App-wide DI. Register every feature repository here (lazy).
class MultiRepositoryWrapper extends StatelessWidget {
  final Widget child;

  const MultiRepositoryWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<SecureStorage>(create: (_) => SecureStorage()),
        // Add feature repositories below, e.g.:
        // RepositoryProvider<ContentRepository>(
        //   create: (c) => ContentRepository(apiProvider: c.read<ApiProvider>()),
        //   lazy: true,
        // ),
      ],
      child: child,
    );
  }
}
