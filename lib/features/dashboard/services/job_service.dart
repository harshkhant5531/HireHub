import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/job_model.dart';

class JobApiResponse {
  final List<JobModel> jobs;
  final int currentPage;
  final bool hasNextPage;

  const JobApiResponse({
    required this.jobs,
    required this.currentPage,
    required this.hasNextPage,
  });
}

class JobService {
  static const String _baseUrl = 'https://www.arbeitnow.com/api/job-board-api';
  static const Duration _timeout = Duration(seconds: 15);

  final http.Client _client;

  JobService({http.Client? client}) : _client = client ?? http.Client();

  Future<JobApiResponse> fetchJobs({int page = 1}) async {
    final uri = Uri.parse('$_baseUrl?page=$page');

    try {
      final response = await _client.get(
        uri,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ).timeout(_timeout);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        final rawList = decoded['data'] as List<dynamic>? ?? [];
        final jobs = rawList
            .map((item) => JobModel.fromJson(item as Map<String, dynamic>))
            .toList();

        final links = decoded['links'] as Map<String, dynamic>? ?? {};
        final hasNext = links['next'] != null;

        return JobApiResponse(
          jobs: jobs,
          currentPage: page,
          hasNextPage: hasNext,
        );
      } else {
        throw ApiException(
          message: 'Server returned ${response.statusCode}',
          statusCode: response.statusCode,
        );
      }
    } on ApiException {
      rethrow;
    } catch (err) {
      throw ApiException(
        message: 'Failed to connect. Check your internet connection.',
        statusCode: null,
      );
    }
  }
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException({required this.message, required this.statusCode});

  @override
  String toString() => 'ApiException: $message (status: $statusCode)';
}
