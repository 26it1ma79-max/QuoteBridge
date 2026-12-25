import 'package:serverpod/serverpod.dart';
import 'generated/protocol.dart';

class ServiceRequestEndpoint extends Endpoint {
  Future<ServiceRequest> createRequest(
    Session session, {
    required String customerName,
    required String category,
    required String description,
    required String address,
  }) async {
    if (customerName.trim().isEmpty ||
        category.trim().isEmpty ||
        description.trim().isEmpty ||
        address.trim().isEmpty) {
      throw ArgumentError('All fields are required.');
    }

    final request = ServiceRequest(
      customerName: customerName.trim(),
      category: category.trim(),
      description: description.trim(),
      address: address.trim(),
      status: 'pending',
      createdAt: DateTime.now().toUtc(),
    );

    return await ServiceRequest.db.insertRow(
      session,
      request,
    );
  }

  Future<List<ServiceRequest>> listRequests(
    Session session,
  ) async {
    return await ServiceRequest.db.find(session);
  }
}
