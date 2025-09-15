import 'package:flutter/cupertino.dart';

/// Pushes a page using CupertinoPageRoute.
/// Usage: pushCupertino(context, AddNewBlogPage());
Future<T?> pushCupertino<T>(BuildContext context, Widget page) {
  return Navigator.of(
    context,
  ).push(CupertinoPageRoute(builder: (context) => page));
}

void pushAndRemoveUntilCupertino(BuildContext context, Widget page) {
  Navigator.of(context).pushAndRemoveUntil(
    CupertinoPageRoute(builder: (context) => page),
    (route) =>
        false, // This predicate always returns false, removing all previous routes.
  );
}
