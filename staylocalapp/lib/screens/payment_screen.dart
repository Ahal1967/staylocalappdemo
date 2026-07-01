import 'package:flutter/material.dart';
import '../models/booking.dart';

class PaymentScreen extends StatelessWidget {
  final Booking booking;
  final VoidCallback onPaid;

  const PaymentScreen({super.key, required this.booking, required this.onPaid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pembayaran')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Homestay: ${booking.homestayName}'),
            Text('Total: Rp ${booking.totalPrice}'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                onPaid();
              },
              child: const Text('Bayar Sekarang'),
            ),
          ],
        ),
      ),
    );
  }
}
