import 'package:flutter/material.dart';
import 'state_widgets.dart';

/// Reusable body that handles loading, error, empty and data states.
class AsyncBody<T> extends StatefulWidget {
  const AsyncBody({
    super.key,
    required this.load,
    required this.builder,
    required this.isEmpty,
    required this.emptyTitle,
    this.emptyMessage,
    this.emptyIcon = Icons.inbox_outlined,
  });

  final Future<T> Function() load;
  final Widget Function(BuildContext context, T data) builder;
  final bool Function(T data) isEmpty;
  final String emptyTitle;
  final String? emptyMessage;
  final IconData emptyIcon;

  @override
  State<AsyncBody<T>> createState() => _AsyncBodyState<T>();
}

class _AsyncBodyState<T> extends State<AsyncBody<T>> {
  late Future<T> _future;
  bool _retrying = false;

  @override
  void initState() {
    super.initState();
    _future = widget.load();
  }

  Future<void> _retry() async {
    setState(() {
      _retrying = true;
      _future = widget.load();
    });
    try {
      await _future;
    } catch (_) {
      // FutureBuilder shows the error; nothing else to do here.
    } finally {
      if (mounted) setState(() => _retrying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const LoadingView();
        }
        if (snapshot.hasError) {
          return ErrorView(
            message: 'Could not load. Check your connection and try again.',
            onRetry: _retry,
            retrying: _retrying,
          );
        }
        final data = snapshot.data as T;
        if (widget.isEmpty(data)) {
          return EmptyView(
            title: widget.emptyTitle,
            message: widget.emptyMessage,
            icon: widget.emptyIcon,
          );
        }
        return widget.builder(context, data);
      },
    );
  }
}
