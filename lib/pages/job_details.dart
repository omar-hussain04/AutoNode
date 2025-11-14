import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class JobDetails extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const JobDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Job Details'),
        backgroundColor: colorScheme.surface,
      ),
      body: const Center(child: Text('Job Details Coming Soon')),
    );
  }
}
