import 'package:flutter/material.dart';

class UserDetail extends StatelessWidget {
  static const route = '/detail:id';
  static const name = 'detail';
  final String? id;
  const UserDetail({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}