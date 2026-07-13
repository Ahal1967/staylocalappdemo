import 'package:flutter/material.dart';
import '../models/booking.dart';

class BookingProvider extends ChangeNotifier {
  final List<Booking> _bookings = [];
  final List<Booking> _reviews = [];

  List<Booking> get bookings => _bookings;
  List<Booking> get reviews => _reviews;

  void addBooking(Booking booking) {
    _bookings.insert(0, booking);
    notifyListeners();
  }

  void addReview(Booking review) {
    _reviews.insert(0, review);
    notifyListeners();
  }
}
