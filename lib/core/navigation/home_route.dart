import 'package:auto_route/auto_route.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/features/auth/data/auth_repository_impl.dart';

PageRouteInfo homeRoute(AuthRepository auth) =>
    auth.isOwner ? const OwnerShellRoute() : const MainShellRoute();
