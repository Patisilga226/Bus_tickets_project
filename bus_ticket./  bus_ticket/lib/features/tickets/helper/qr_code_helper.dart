class QrCodeHelper {
  static bool isQrValid(Map<String, dynamic> reservation) {
    final now = DateTime.now();
    final qrValidUntil = reservation['qr_valid_until'] != null
        ? DateTime.parse(reservation['qr_valid_until'] as String)
        : null;
    return qrValidUntil != null && now.isBefore(qrValidUntil);
  }

  static String formatDateTime(String? dateStr) {
    if (dateStr == null) return 'Date inconnue';
    try {
      final dt = DateTime.parse(dateStr);
      return '${dt.day}/${dt.month}/${dt.year} ${dt.hour}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return 'Format invalide';
    }
  }
}