import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;

class NetworkInfo {
  final Connectivity _connectivity;

  NetworkInfo(this._connectivity);

  Future<bool> get hasGoodConnection async {
    final results = await _connectivity.checkConnectivity();

    if (results.contains(ConnectivityResult.none)) {
      return false;
    }

    if (results.contains(ConnectivityResult.wifi) ||
        results.contains(ConnectivityResult.mobile)) {
      return await _hasLowLatency();
    }

    return false;
  }

  Future<bool> get hasNoConnection async {
    final results = await _connectivity.checkConnectivity();
    return results.contains(ConnectivityResult.none);
  }

  Future<bool> _hasLowLatency() async {
    try {
      final stopwatch = Stopwatch()..start();

      final response = await http
          .get(Uri.parse('https://www.google.com'))
          .timeout(const Duration(seconds: 2));

      stopwatch.stop();

      return response.statusCode == 200 && stopwatch.elapsedMilliseconds < 800;
    } catch (_) {
      return false;
    }
  }
}
