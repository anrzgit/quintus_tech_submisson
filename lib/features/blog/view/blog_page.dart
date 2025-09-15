import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/features/auth/bloc/auth_bloc.dart';

class BlogPageScreen extends StatefulWidget {
  const BlogPageScreen({super.key});

  @override
  State<BlogPageScreen> createState() => _BlogPageScreenState();
}

class _BlogPageScreenState extends State<BlogPageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Blog Page'),
        actions: [
          TextButton.icon(
            onPressed: () {
              context.read<AuthBloc>().add(AuthSignOutEvent());
            },
            icon: const Icon(Icons.logout, color: Colors.white),
            label: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Center(child: Text('Welcome to the Blog Page!')),
    );
  }
}
