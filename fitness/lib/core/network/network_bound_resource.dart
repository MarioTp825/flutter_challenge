import 'dart:async';
import 'package:fitness/core/network/network_info.dart';

class NetworkBoundResource {
  final NetworkInfo networkInfo;

  NetworkBoundResource(this.networkInfo);

  Future<T> getData<T>({
    required Future<T> Function() remoteCall,
    required Future<T> Function() localCall,
    Future<void> Function(T)? saveCall,
    bool forceCache = false,
  }) async {
    if (forceCache) {
      return await localCall();
    }

    final hasGoodConnection = await networkInfo.hasGoodConnection;

    if (hasGoodConnection) {
      try {
        final remoteData = await remoteCall();
        if (saveCall != null) {
          await saveCall(remoteData);
        }
        return remoteData;
      } catch (_) {
        return await localCall();
      }
    }

    return await localCall();
  }
}
