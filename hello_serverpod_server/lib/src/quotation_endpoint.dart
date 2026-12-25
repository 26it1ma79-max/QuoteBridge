import 'package:serverpod/serverpod.dart';
import 'generated/protocol.dart';

class QuotationEndpoint extends Endpoint {
  Future<Quotation> createQuotation(
    Session session, {
    required int serviceRequestId,
    required String providerName,
    required double price,
    required String message,
  }) async {
    if (price <= 0 || providerName.trim().isEmpty) {
      throw ArgumentError('Invalid quotation details.');
    }

    final quotation = Quotation(
      serviceRequestId: serviceRequestId,
      providerName: providerName.trim(),
      price: price,
      message: message.trim(),
      status: 'pending',
      createdAt: DateTime.now().toUtc(),
    );

    return await Quotation.db.insertRow(session, quotation);
  }

  Future<List<Quotation>> listQuotations(Session session) async {
    return await Quotation.db.find(session);
  }

  Future<Quotation> updateQuotationStatus(
    Session session, {
    required int quotationId,
    required String status,
  }) async {
    if (status != 'accepted' && status != 'rejected') {
      throw ArgumentError('Invalid quotation status.');
    }

    final quotation = await Quotation.db.findById(session, quotationId);

    if (quotation == null) {
      throw Exception('Quotation not found.');
    }

    if (quotation.status != 'pending') {
      throw Exception('Quotation has already been responded to.');
    }

    quotation.status = status;

    return await Quotation.db.updateRow(session, quotation);
  }
}
