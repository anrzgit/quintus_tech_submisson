import 'package:flutter/cupertino.dart';

/// Pushes a page using CupertinoPageRoute.
/// Usage: pushCupertino(context, AddNewBlogPage());
Future<T?> pushCupertino<T>(BuildContext context, Widget page) {
  return Navigator.of(
    context,
  ).push(CupertinoPageRoute(builder: (context) => page));
}
