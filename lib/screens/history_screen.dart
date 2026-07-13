import 'package:flutter/material.dart';
import '../widgets/booking_tile.dart';

class HistoryScreen extends StatefulWidget {
  final List<Map<String, dynamic>> initialHistory;

  const HistoryScreen({
    super.key,
    this.initialHistory = const [],
  });

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late List<Map<String, dynamic>> history;

  @override
  void initState() {
    super.initState();
    history = [
      ...widget.initialHistory,
      {
        'name': 'Homestay Bromo By Posnya Seni Godod',
        'location': 'Jl. Suryodiningratan, D.I.Yogyakarta',
        'date': '12 Jun 2026',
        'status': 'Selesai',
        'price': 250000,
      },
      {
        'name': 'Homestay Lawu By Posnya Seni Godod',
        'location': 'Jl. Suryodiningratan, D.I.Yogyakarta',
        'date': '18 Jun 2026',
        'status': 'Menunggu',
        'price': 350000,
      },
      {
        'name': 'Homestay Merbabu By Posnya Seni Godod',
        'location': 'Jl. Suryodiningratan, D.I.Yogyakarta',
        'date': '20 Jun 2026',
        'status': 'Dibatalkan',
        'price': 200000,
      },
    ];
  }

  void addBooking(Map<String, dynamic> booking) {
    setState(() {
      history.insert(0, booking);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF5F8FF), Color(0xFFEAF2FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
            children: [
              Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF2FF),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.history_rounded,
                      color: Color(0xFF2F80ED),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Riwayat',
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFF101828),
                                  letterSpacing: -0.4,
                                ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Aktivitas booking kamu',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 18,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF2FF),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.event_note_rounded,
                        color: Color(0xFF2F80ED),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Semua aktivitas pemesanan kamu ada di sini.',
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              if (history.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 80),
                  child: Center(
                    child: Text('Belum ada riwayat booking.'),
                  ),
                )
              else
                ...history.map(
                  (item) => BookingTile(
                    homestayName: item['name'] as String,
                    location: item['location'] as String,
                    date: item['date'] as String,
                    status: item['status'] as String,
                    price: item['price'] as int,
                    onTap: () {},
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
