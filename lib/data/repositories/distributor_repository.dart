import 'package:flutter/foundation.dart'; // For debugPrint
import '../models/distributor.dart';
import '../models/retailer.dart';
import '../services/api_service.dart';

class DistributorRepository {
  final ApiService api;
  DistributorRepository(this.api);

  /// Generic fetch method (works for Distributor + Retailer)
  Future<Map<String, dynamic>> fetchEntities<T>({
    required int page,
    required String type, // Must be exactly "Distributor" or "Retailer"
    required T Function(Map<String, dynamic>) fromJson,
  }) async {
    if (page < 1) throw Exception('Page number must be positive');
    if (!['Distributor', 'Retailer'].contains(type)) {
      throw Exception('Invalid type: $type');
    }

    final endpoint = '/get_retailer_distributor_master/$page';
    final body = {'type': type}; // Keep exact case

    try {
      final res = await api.postFormData(endpoint, body: body);
      if (res['st'] != 'success') {
        throw Exception(res['msg'] ?? 'Failed to fetch $type');
      }

      final data = res['data'] as List<dynamic>? ?? [];
      final entities = data.map((e) {
        if (e is Map<String, dynamic>) {
          return fromJson(e);
        } else {
          throw Exception('Invalid data format in response');
        }
      }).toList();

      return {
        'entities': entities,
        'pagination': res['pagination'] as Map<String, dynamic>? ?? {},
      };
    } catch (e) {
      debugPrint('Error fetching $type: $e');
      rethrow;
    }
  }

  /// Add / Update distributor
  Future<Map<String, dynamic>> addOrUpdateDistributor(
      Map<String, dynamic> body) async {
    final endpoint = '/add_distributor';
    return _addOrUpdateEntity(
      endpoint: endpoint,
      body: body,
      type: 'Distributor',
      isUpdate: body.containsKey('id') && body['id'] != null,
    );
  }

  /// Add / Update retailer
  Future<Map<String, dynamic>> addOrUpdateRetailer(
      Map<String, dynamic> body) async {
    final endpoint = '/add_distributor'; // Same API as distributor
    return _addOrUpdateEntity(
      endpoint: endpoint,
      body: body,
      type: 'Retailer',
      isUpdate: body.containsKey('id') && body['id'] != null,
    );
  }

  // Shared add/update method
  Future<Map<String, dynamic>> _addOrUpdateEntity({
    required String endpoint,
    required Map<String, dynamic> body,
    required String type,
    bool isUpdate = false,
  }) async {
    final normalizedBody = _validateAndNormalizeBody(body, type);

    try {
      final res = await api.postFormData(endpoint, body: normalizedBody);
      if (res['st'] != 'success') {
        if (res['msg']?.contains('Already Exist') ?? false) {
          throw Exception('Business name already exists');
        }
        throw Exception(res['msg'] ?? 'Operation failed');
      }
      return res;
    } catch (e) {
      debugPrint('Error in $type operation: $e');
      rethrow;
    }
  }

  // Validate and normalize data
  Map<String, dynamic> _validateAndNormalizeBody(
      Map<String, dynamic> body, String type) {
    final requiredFields = [
      'business_name',
      'business_type',
      'gst_no',
      'address',
      'pincode',
      'name',
      'mobile',
      'state',
      'city',
      'region_id',
      'area_id',
      'app_pk',
      'bank_account_id',
      'brand_ids',
    ];
    if (type == 'Retailer') {
      requiredFields.add('parent_id');
    }

    for (final field in requiredFields) {
      if (!body.containsKey(field) || body[field] == null) {
        throw Exception('Missing or null field: $field');
      }
    }

    final normalized = Map<String, dynamic>.from(body);
    normalized['type'] = type;
    normalized['user_id'] ??= '45';
    normalized['trans_bank_ac'] = body['bank_account_id'].toString();

    if (type == 'Retailer') {
      normalized['parent_id'] ??= '0';
    }

    if (body['brand_ids'] is List) {
      normalized['brand_ids'] = (body['brand_ids'] as List).join(',');
    } else if (body['brand_ids'] is String) {
      normalized['brand_ids'] = body['brand_ids'].replaceAll(';', ',');
    }

    return normalized;
  }
}
