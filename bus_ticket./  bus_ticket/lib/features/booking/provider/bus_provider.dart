import 'package:flutter/foundation.dart';
import '../../../core/network/api_client.dart';
import '../models/bus_model.dart';


class BusProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Bus> _buses = [];
  bool _isLoading = false;
  String? _error;

  List<Bus> get buses => _buses;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchBuses() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final busesData = await _apiService.getBuses();
      _buses = busesData.map((bus) => Bus.fromJson(bus)).toList();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Filtrer par route
  List<Bus> filterByRoute(String route) {
    return _buses.where((bus) => bus.route.toLowerCase().contains(route.toLowerCase())).toList();
  }

  // Filtrer par date
  List<Bus> filterByDate(DateTime date) {
    return _buses.where((bus) =>
    bus.departureTime.year == date.year &&
        bus.departureTime.month == date.month &&
        bus.departureTime.day == date.day
    ).toList();
  }
}