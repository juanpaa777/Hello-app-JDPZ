import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProgressScreen extends StatelessWidget {
  static const String name = 'progress-screen';

  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress indicator'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Volver'),
        onPressed: () => context.pop(),
        icon: const Icon(Icons.arrow_back_ios_new_rounded),
      ),
      body: const _ProgressView(),
    );
  }
}

class _ProgressView extends StatelessWidget {
  const _ProgressView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
           Text('Progress indicator'),
           SizedBox(height: 30),
           CircularProgressIndicator(),
           SizedBox(height: 30),
           LinearProgressIndicator(),
           SizedBox(height: 30),
          StreamBuilder<double>(
            stream: Stream.periodic(
              const Duration(milliseconds: 300),
              (count) => (count * 2) / 100,
            ).take(51),
            builder: (context, snapshot) {
              final progressValue = snapshot.data ?? 0;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    CircularProgressIndicator(
                      value: progressValue,
                      strokeWidth: 2,
                      backgroundColor: Colors.black45,
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: progressValue,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Text('${(progressValue * 100).toInt()}%'),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
