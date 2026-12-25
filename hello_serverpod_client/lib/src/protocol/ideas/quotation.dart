/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Quotation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Quotation._({
    this.id,
    required this.serviceRequestId,
    required this.providerName,
    required this.price,
    required this.message,
    required this.status,
    required this.createdAt,
  });

  factory Quotation({
    int? id,
    required int serviceRequestId,
    required String providerName,
    required double price,
    required String message,
    required String status,
    required DateTime createdAt,
  }) = _QuotationImpl;

  factory Quotation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Quotation(
      id: jsonSerialization['id'] as int?,
      serviceRequestId: jsonSerialization['serviceRequestId'] as int,
      providerName: jsonSerialization['providerName'] as String,
      price: (jsonSerialization['price'] as num).toDouble(),
      message: jsonSerialization['message'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int serviceRequestId;

  String providerName;

  double price;

  String message;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [Quotation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Quotation copyWith({
    int? id,
    int? serviceRequestId,
    String? providerName,
    double? price,
    String? message,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Quotation',
      if (id != null) 'id': id,
      'serviceRequestId': serviceRequestId,
      'providerName': providerName,
      'price': price,
      'message': message,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Quotation',
      if (id != null) 'id': id,
      'serviceRequestId': serviceRequestId,
      'providerName': providerName,
      'price': price,
      'message': message,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuotationImpl extends Quotation {
  _QuotationImpl({
    int? id,
    required int serviceRequestId,
    required String providerName,
    required double price,
    required String message,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         serviceRequestId: serviceRequestId,
         providerName: providerName,
         price: price,
         message: message,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Quotation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Quotation copyWith({
    Object? id = _Undefined,
    int? serviceRequestId,
    String? providerName,
    double? price,
    String? message,
    String? status,
    DateTime? createdAt,
  }) {
    return Quotation(
      id: id is int? ? id : this.id,
      serviceRequestId: serviceRequestId ?? this.serviceRequestId,
      providerName: providerName ?? this.providerName,
      price: price ?? this.price,
      message: message ?? this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
