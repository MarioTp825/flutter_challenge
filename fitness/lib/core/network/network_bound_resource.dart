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
      return await _getLocalData(
        () => _getRemoteDataAndSaveIt(remoteCall, saveCall),
        localCall,
      );
    }
    final hasGoodConnection = await networkInfo.hasGoodConnection;
    if (hasGoodConnection) {
      return await _getRemoteDataAndSaveIt(remoteCall, saveCall);
    }
    return await _getLocalData(
      () => _getRemoteDataAndSaveIt(remoteCall, saveCall),
      localCall,
    );
  }

  Future<T> _getLocalData<T>(
    Future<T> Function() remoteCall,
    Future<T> Function() localCall,
  ) async {
    try {
      return await localCall();
    } catch (_) {
      if (await networkInfo.hasNoConnection) {
        throw Exception('No connection');
      }
      return await remoteCall();
    }
  }

  Future<T> _getRemoteDataAndSaveIt<T>(
    Future<T> Function() remoteCall,
    Future<void> Function(T)? saveCall,
  ) async {
    final remoteData = await remoteCall();
    if (saveCall != null) {
      await saveCall(remoteData);
    }
    return remoteData;
  }
}
