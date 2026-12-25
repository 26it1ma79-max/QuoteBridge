import 'package:flutter/material.dart';
import '../client.dart';
import 'service_request_screen.dart';

class CustomerDashboardScreen extends StatefulWidget {
  const CustomerDashboardScreen({super.key});

  @override
  State<CustomerDashboardScreen> createState() =>
      _CustomerDashboardScreenState();
}

class _CustomerDashboardScreenState extends State<CustomerDashboardScreen> {
  late Future<dynamic> _requestsFuture;
  late Future<dynamic> _quotationsFuture;

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _refreshData() {
    _requestsFuture = client.serviceRequest.listRequests();
    _quotationsFuture = client.quotation.listQuotations();
  }

  void _reload() {
    setState(() {
      _refreshData();
    });
  }

  Future<void> _openService(String category) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ServiceRequestScreen(category: category),
      ),
    );

    if (mounted) {
      _reload();
    }
  }

  Future<void> _respondToQuotation(
    dynamic quotation,
    String status,
  ) async {
    try {
      await client.quotation.updateQuotationStatus(
        quotationId: quotation.id!,
        status: status,
      );

      if (!mounted) return;

      _reload();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            status == 'accepted'
                ? 'Quotation accepted successfully!'
                : 'Quotation rejected.',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF172554),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: AppBar(
        title: const Text(
          'QuoteBridge',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF3157D5),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _reload,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _reload();
        },
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Welcome, Customer!',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172554),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Find trusted professionals for your home.',
              style: TextStyle(color: Colors.grey),
            ),

            _sectionTitle('Popular Services'),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.7,
              children: [
                _ServiceCard(
                  title: 'Electrician',
                  icon: Icons.electrical_services,
                  onTap: () => _openService('Electrician'),
                ),
                _ServiceCard(
                  title: 'Plumber',
                  icon: Icons.plumbing,
                  onTap: () => _openService('Plumber'),
                ),
                _ServiceCard(
                  title: 'Carpenter',
                  icon: Icons.carpenter,
                  onTap: () => _openService('Carpenter'),
                ),
                _ServiceCard(
                  title: 'Painter',
                  icon: Icons.format_paint,
                  onTap: () => _openService('Painter'),
                ),
              ],
            ),

            _sectionTitle('My Service Requests'),

            FutureBuilder(
              future: _requestsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                }

                final requests = snapshot.data ?? [];

                if (requests.isEmpty) {
                  return const Text('No service requests yet.');
                }

                return Column(
                  children: requests.map<Widget>((request) {
                    return Card(
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        title: Text(
                          request.category,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          'Customer: ${request.customerName}\n'
                          '${request.description}\n'
                          'Address: ${request.address}\n'
                          'Status: ${request.status}',
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),

            _sectionTitle('Received Quotations'),

            FutureBuilder(
              future: _quotationsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                }

                final quotations = snapshot.data ?? [];

                if (quotations.isEmpty) {
                  return const Text(
                    'No quotations received yet.',
                  );
                }

                return Column(
                  children: quotations.map<Widget>((quotation) {
                    final status = quotation.status.toString();

                    return Card(
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              quotation.providerName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Request ID: ${quotation.serviceRequestId}',
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '₹${quotation.price}',
                              style: const TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3157D5),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(quotation.message),
                            const SizedBox(height: 12),

                            if (status == 'pending')
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () => _respondToQuotation(
                                        quotation,
                                        'accepted',
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.green,
                                        foregroundColor: Colors.white,
                                      ),
                                      child: const Text('Accept'),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () => _respondToQuotation(
                                        quotation,
                                        'rejected',
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.red,
                                      ),
                                      child: const Text('Reject'),
                                    ),
                                  ),
                                ],
                              )
                            else
                              Text(
                                'Status: ${status.toUpperCase()}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: status == 'accepted'
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),

            _sectionTitle('How QuoteBridge Works'),

            const ListTile(
              leading: Icon(Icons.send, color: Color(0xFF3157D5)),
              title: Text('Submit your service request'),
            ),
            const ListTile(
              leading: Icon(Icons.request_quote, color: Color(0xFF3157D5)),
              title: Text('Receive quotations from providers'),
            ),
            const ListTile(
              leading: Icon(Icons.check_circle, color: Color(0xFF3157D5)),
              title: Text('Choose the best quotation'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _ServiceCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5EAF5)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: const Color(0xFF3157D5)),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
