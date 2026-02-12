import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:3000/api';

  late Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: Duration(seconds: 15),
        receiveTimeout: Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
        },
      ),
    );

    // Interceptor pour ajouter le token JWT
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('jwt_token');

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          return handler.next(options);
        },
        onError: (error, handler) {
          // Gestion des erreurs globales
          if (error.response?.statusCode == 401) {
            // Token expiré, rediriger vers login
            print('Token expiré');
          }
          return handler.next(error);
        },
      ),
    );
  }

  // ===== AUTHENTIFICATION =====

  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String name,
    String? phone,
  }) async {
    try {
      final response = await _dio.post('/auth/register', data: {
        'email': email,
        'password': password,
        'name': name,
        'phone': phone,
      });
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });

      // Sauvegarder le token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('jwt_token', response.data['token']);
      await prefs.setString('user_id', response.data['user']['id'].toString());

      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
    await prefs.remove('user_id');
  }

  Future<Map<String, dynamic>> employeeLogin({
    required int employeeId,
    required int busId,
  }) async {
    final response = await _dio.post('/auth/employee-login', data: {
      'employee_id': employeeId,
      'bus_id': busId,
    });
    // Sauvegarder token
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('jwt_token', response.data['token']);
    return response.data;
  }

  Future<List<Map<String, dynamic>>> getClients({String status = 'all', int? busId}) async {
    final query = <String, dynamic>{};
    if (status != 'all') query['status'] = status;
    if (busId != null) query['bus_id'] = busId;
    final response = await _dio.get('/scan-qr/clients', queryParameters: query);
    return List<Map<String, dynamic>>.from(response.data['clients']);
  }

  // ===== BUS =====

  Future<List<Map<String, dynamic>>> getBuses() async {
    try {
      final response = await _dio.get('/buses');
      return List<Map<String, dynamic>>.from(response.data['buses']);
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getBusById(int busId) async {
    try {
      final response = await _dio.get('/buses/$busId');
      return response.data['bus'];
    } catch (e) {
      rethrow;
    }
  }

  // ===== RÉSERVATIONS =====

  Future<Map<String, dynamic>> createReservation({
    required int busId,
    int? seatNumber,
  }) async {
    try {
      final response = await _dio.post('/reservations', data: {
        'bus_id': busId,
        'seat_number': seatNumber,
      });
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> getReservations() async {
    try {
      final response = await _dio.get('/reservations');
      return List<Map<String, dynamic>>.from(response.data['reservations']);
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getReservationById(int reservationId) async {
    try {
      final response = await _dio.get('/reservations/$reservationId');
      return response.data['reservation'];
    } catch (e) {
      rethrow;
    }
  }

  Future<void> cancelReservation(int reservationId) async {
    try {
      await _dio.delete('/reservations/$reservationId');
    } catch (e) {
      rethrow;
    }
  }

  // ===== PAIEMENTS =====

  Future<List<Map<String, dynamic>>> getPayments() async {
    try {
      final response = await _dio.get('/payments');
      return List<Map<String, dynamic>>.from(response.data['payments']);
    } catch (e) {
      rethrow;
    }
  }

  // ===== QR ====
  Future<String> getReservationQr(int reservationId) async {
    try {
      final response = await _dio.get('/reservations/$reservationId/qrcode');
      return response.data['qr_code'] as String; // data:image/png;base64,...
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> getUserReservations() async {
    try {
      final response = await _dio.get('/reservations');
      return List<Map<String, dynamic>>.from(response.data['reservations']);
    } catch (e) {
      rethrow;
    }
  }
  // ===== SCAN QR =====

  Future<Map<String, dynamic>> scanQrCode(String qrCode) async {
    try {
      final response = await _dio.post('/scan-qr', data: {
        'qr_code': qrCode,
      });
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  // ===== UTILISATEUR =====

  Future<Map<String, dynamic>> getUserProfile(int userId) async {
    try {
      final response = await _dio.get('/users/$userId');
      return response.data['user'];
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> updateUserProfile({
    required int userId,
    String? name,
    String? phone,
  }) async {
    try {
      final response = await _dio.put('/users/$userId', data: {
        'name': name,
        'phone': phone,
      });
      return response.data['user'];
    } catch (e) {
      rethrow;
    }
  }
}