import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/esahyogi_models.dart';

class EsahyogiApi {
  EsahyogiApi({http.Client? client}) : _client = client ?? http.Client();

  static const String _defaultBaseUrl = String.fromEnvironment(
    'ESAHYOGI_API_BASE_URL',
    defaultValue: 'http://10.0.2.2:5000',
  );

  final http.Client _client;

  String get baseUrl => _defaultBaseUrl;

  Future<DashboardStats> fetchStats() async {
    final response = await _client
        .get(_buildUri('/api/stats/'))
        .timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw ApiException(_extractMessage(response));
    }

    return DashboardStats.fromJson(_decodeBody(response));
  }

  Future<ComplaintSubmissionResult> submitComplaint(ComplaintDraft draft) async {
    final request = http.MultipartRequest(
      'POST',
      _buildUri('/api/complaints/'),
    )..fields.addAll(draft.toApiFields());

    final streamedResponse =
        await request.send().timeout(const Duration(seconds: 30));
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode != 201) {
      throw ApiException(_extractMessage(response));
    }

    return ComplaintSubmissionResult.fromJson(_decodeBody(response));
  }

  Future<ComplaintStatus> fetchComplaint(String trackingId) async {
    final response = await _client
        .get(
          _buildUri(
            '/api/complaints/',
            <String, String>{'tracking_id': trackingId},
          ),
        )
        .timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw ApiException(_extractMessage(response));
    }

    return ComplaintStatus.fromJson(_decodeBody(response));
  }

  void dispose() {
    _client.close();
  }

  Uri _buildUri(String path, [Map<String, String>? queryParameters]) {
    final normalizedBase =
        baseUrl.endsWith('/') ? baseUrl.substring(0, baseUrl.length - 1) : baseUrl;
    return Uri.parse('$normalizedBase$path')
        .replace(queryParameters: queryParameters);
  }

  Map<String, dynamic> _decodeBody(http.Response response) {
    if (response.body.isEmpty) {
      return const <String, dynamic>{};
    }

    final decoded = jsonDecode(response.body);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }

    if (decoded is Map) {
      return decoded.map((key, value) => MapEntry(key.toString(), value));
    }

    throw const ApiException('Unexpected response format from server.');
  }

  String _extractMessage(http.Response response) {
    try {
      final body = _decodeBody(response);
      final error = body['error'] ?? body['message'];
      if (error is String && error.trim().isNotEmpty) {
        return error;
      }
    } catch (_) {
      // Fall back to a generic message for non-JSON responses.
    }

    return 'Request failed with status ${response.statusCode}.';
  }
}

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
