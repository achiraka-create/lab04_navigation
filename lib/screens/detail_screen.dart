import 'package:flutter/material.dart';
import '../models/task.dart';

// TODO(Step 6): This screen needs a `final Task task;` field and
//   `const DetailScreen({super.key, required this.task});`

/// S3: receive the selected Task through the constructor.
/// The object is shared with Home, so changing `task.done` changes that
/// same object; Home will refresh its list after receiving `true`.
class DetailScreen extends StatefulWidget {
  // TODO(Step 6): Add `final Task task;`
  final Task task;

  // TODO(Step 6): Add `const DetailScreen({super.key, required this.task});`
  const DetailScreen({super.key, required this.task});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // TODO(Step 6): Add a `_done()` method that calls
  //   Navigator.pop(context, true).

  // TODO(Step 8): Add an AppLifecycleListener field.
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();

    // TODO(Step 8): Print a message when Detail is created.
    debugPrint('Detail: initState');

    // TODO(Step 8): Listen for the app being paused.
    _listener = AppLifecycleListener(
      onPause: () {
        debugPrint('App: paused');
      },
    );
  }

  void _done() {
    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    // TODO(Step 8): Dispose the lifecycle listener.
    _listener.dispose();

    // TODO(Step 8): Print a message when Detail is closed.
    debugPrint('Detail: dispose');

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO(Step 6): Return a Scaffold that displays
    //   widget.task.title
    //   and an ElevatedButton that calls `_done`.
    final t = widget.task;
    return Scaffold(
      appBar: AppBar(title: Text('${t.title} · 67111823')),
      body: Center(
        child: FilledButton(
          onPressed: _done,
          child: const Text('Mark done'),
        ),
      ),
    );
  }
}