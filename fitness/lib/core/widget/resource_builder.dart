import 'package:fitness/core/state/resource_state.dart';
import 'package:flutter/material.dart';

class ResourceBuilder<T> extends StatelessWidget {
  final Resource<T> resource;
  final Widget Function(BuildContext context) onLoading;
  final Widget Function(BuildContext context, T data) onSuccess;
  final Widget Function(BuildContext context, String message)? onError;

  const ResourceBuilder({
    super.key,
    required this.resource,
    required this.onLoading,
    required this.onSuccess,
    this.onError,
  });

  @override
  Widget build(BuildContext context) {
    if (resource is Loading) {
      return onLoading(context);
    } else if (resource is Failure) {
      final message = (resource as Failure).message;
      if (onError != null) {
        return onError!(context, message);
      }
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Error: $message',
            style: const TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else if (resource is Success<T>) {
      return onSuccess(context, (resource as Success<T>).data);
    }
    return const SizedBox.shrink();
  }
}
