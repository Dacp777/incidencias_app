import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/incidencia.dart';

class N8nService {
  // 👇 Reemplaza con tu URL real de n8n cuando la tengas
  static const String _webhookUrl =
      'https://TU-N8N.app.n8n.cloud/webhook/incidencias';

  static Future<bool> enviarIncidencia(Incidencia incidencia) async {
    try {
      final response = await http.post(
        Uri.parse(_webhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(incidencia.toJson()),
      ).timeout(const Duration(seconds: 10));

      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (e) {
      print('Error al enviar a n8n: $e');
      return false;
    }
  }
}