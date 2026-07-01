import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/homestay.dart';
import 'success_screen.dart';

class BookingScreen extends StatefulWidget {
  final Homestay homestay;

  const BookingScreen({super.key, required this.homestay});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? checkIn;
  DateTime? checkOut;
  int guests = 2;
  int rooms = 1;
  String paymentMethod = 'Transfer Bank';

  final notesController = TextEditingController();

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(bool isCheckIn) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      setState(() {
        if (isCheckIn) {
          checkIn = picked;
          if (checkOut != null && checkOut!.isBefore(checkIn!)) {
            checkOut = null;
          }
        } else {
          checkOut = picked;
        }
      });
    }
  }

  int get totalNights {
    if (checkIn == null || checkOut == null) return 1;
    final diff = checkOut!.difference(checkIn!).inDays;
    return diff <= 0 ? 1 : diff;
  }

  double get subtotal => widget.homestay.price * totalNights.toDouble();
  double get serviceFee => subtotal * 0.1;
  double get total => subtotal + serviceFee;

  void _confirmBooking() {
    final booking = {
      'name': widget.homestay.name,
      'location': widget.homestay.location,
      'date': checkIn == null
          ? '-'
          : '${checkIn!.day}/${checkIn!.month}/${checkIn!.year}',
      'status': 'Selesai',
      'price': widget.homestay.price,
    };

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => SuccessScreen(
          homestayName: widget.homestay.name,
          totalPrice: total,
          bookingData: booking,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final options = ['Transfer Bank', 'E-Wallet', 'Bayar di tempat'];
    final priceFormat = NumberFormat('#,##0', 'id_ID');

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      appBar: AppBar(
        title: const Text('Booking Homestay'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: const Color(0xFF0F172A),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Row(
                  children: [
                    Image.asset(
                      widget.homestay.imageUrl,
                      width: 110,
                      height: 110,
                      fit: BoxFit.cover,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.homestay.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              widget.homestay.location,
                              style: TextStyle(
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '${priceFormat.format(widget.homestay.price)}/malam',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2F80ED),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            _sectionTitle('Pilih tanggal'),
            const SizedBox(height: 12),
            _dateCard(
              title: 'Check-in',
              value: checkIn == null
                  ? 'Pilih tanggal'
                  : '${checkIn!.day}/${checkIn!.month}/${checkIn!.year}',
              onTap: () => _pickDate(true),
            ),
            const SizedBox(height: 12),
            _dateCard(
              title: 'Check-out',
              value: checkOut == null
                  ? 'Pilih tanggal'
                  : '${checkOut!.day}/${checkOut!.month}/${checkOut!.year}',
              onTap: () => _pickDate(false),
            ),
            const SizedBox(height: 20),
            _sectionTitle('Jumlah tamu & kamar'),
            const SizedBox(height: 12),
            _counterCard(
              label: 'Tamu',
              value: guests,
              onMinus: () => setState(() {
                if (guests > 1) guests--;
              }),
              onPlus: () => setState(() => guests++),
            ),
            const SizedBox(height: 12),
            _counterCard(
              label: 'Kamar',
              value: rooms,
              onMinus: () => setState(() {
                if (rooms > 1) rooms--;
              }),
              onPlus: () => setState(() => rooms++),
            ),
            const SizedBox(height: 20),
            _sectionTitle('Metode pembayaran'),
            const SizedBox(height: 12),
            RadioGroup<String>(
              groupValue: paymentMethod,
              onChanged: (value) {
                setState(() {
                  paymentMethod = value ?? paymentMethod;
                });
              },
              child: Column(
                children: options.map((option) => _paymentOption(option)).toList(),
              ),
            ),
            const SizedBox(height: 20),
            _sectionTitle('Catatan tambahan'),
            const SizedBox(height: 12),
            TextField(
              controller: notesController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Contoh: ingin late check-in, kamar lantai bawah, dll.',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ringkasan pembayaran',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _summaryRow('Subtotal', priceFormat.format(subtotal)),
                  const SizedBox(height: 8),
                  _summaryRow('Biaya layanan', priceFormat.format(serviceFee)),
                  const Divider(height: 24),
                  _summaryRow('Total', priceFormat.format(total), isTotal: true),
                ],
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _confirmBooking,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F80ED),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Konfirmasi Booking',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.2,
      ),
    );
  }

  Widget _dateCard({
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_month_rounded, color: Color(0xFF2F80ED)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }

  Widget _counterCard({
    required String label,
    required int value,
    required VoidCallback onMinus,
    required VoidCallback onPlus,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Row(
            children: [
              IconButton(
                onPressed: onMinus,
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Text(
                '$value',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              IconButton(
                onPressed: onPlus,
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _paymentOption(String label) {
    return RadioListTile<String>(
      value: label,
      title: Text(label),
      contentPadding: EdgeInsets.zero,
      dense: true,
    );
  }

  Widget _summaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.w800 : FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: FontWeight.w800,
            color: isTotal ? const Color(0xFF2F80ED) : Colors.black87,
          ),
        ),
      ],
    );
  }
}