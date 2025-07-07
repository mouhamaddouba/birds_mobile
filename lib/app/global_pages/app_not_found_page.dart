import 'package:flutter/material.dart';


class AppNotFoundPage extends StatelessWidget {
  const AppNotFoundPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text(
          '404 - Page not found!',
        ),
      ),
    );
  }
}
