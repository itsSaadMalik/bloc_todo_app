import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static final GoRouter routes = GoRouter(
    routes: [],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Error :${state.uri}'))),
  );
}
