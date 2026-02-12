import 'package:flutter/foundation.dart';

import '../../../core/network/api_client.dart';

class ReservationProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Map<String, dynamic>> _reservations = [];
  bool _isLoading = false;
  String? _error;

  List<Map<String, dynamic>> get reservations => _reservations;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchReservations() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _reservations = await _apiService.getReservations();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> createReservation({
    required int busId,
    int? seatNumber,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _apiService.createReservation(
        busId: busId,
        seatNumber: seatNumber,
      );
      await fetchReservations(); // Rafraîchir la liste
      return result;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> cancelReservation(int reservationId) async {
    try {
      await _apiService.cancelReservation(reservationId);
      await fetchReservations();
    } catch (e) {
      _error = e.toString();
      rethrow;
    }
  }
}