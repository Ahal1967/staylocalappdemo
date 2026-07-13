import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseHelper {
  // Mengambil instance client Supabase
  final SupabaseClient supabase = Supabase.instance.client;

  // ==========================================
  // 1. FUNGSI AUTENTIKASI (DAFTAR & LOGIN)
  // ==========================================

  // Fungsi Daftar Akun Baru
  Future<AuthResponse> signUp(String email, String password, String name, String role) async {
    final response = await supabase.auth.signUp(email: email, password: password);

    // Setelah daftar berhasil, otomatis masukkan data profil ke tabel 'profiles'
    if (response.user != null) {
      await supabase.from('profiles').insert({
        'id': response.user!.id,
        'name': name,
        'role': role,
      });
    }
    return response;
  }

  // Fungsi Login
  Future<AuthResponse> signIn(String email, String password) async {
    return await supabase.auth.signInWithPassword(email: email, password: password);
  }

  // ==========================================
  // 2. FUNGSI UNTUK DATA TOKO / UMKM
  // ==========================================

  // Fungsi Upload Foto Toko ke Storage Bucket & Mengambil URL-nya
  Future<String> uploadImage(File imageFile) async {
    final String fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';

    // Mengunggah ke bucket 'shop-images' yang telah kita buat secara publik
    await supabase.storage.from('shop-images').upload(fileName, imageFile);

    // Mengambil URL publik gambar tersebut
    final String publicUrl = supabase.storage.from('shop-images').getPublicUrl(fileName);
    return publicUrl;
  }

  // Fungsi Menyimpan Data Toko Baru ke Database
  Future<void> createShop({
    required String shopName,
    required String description,
    required String address,
    required String category,
    required String imageUrl,
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw 'Anda harus login terlebih dahulu!';

    await supabase.from('shops').insert({
      'owner_id': user.id,
      'shop_name': shopName,
      'description': description,
      'address': address,
      'category': category,
      'image_url': imageUrl,
    });
  }

  // Fungsi Mengambil Semua Data Toko (Untuk Beranda/Home)
  Future<List<Map<String, dynamic>>> getAllShops() async {
    final data = await supabase.from('shops').select();
    return List<Map<String, dynamic>>.from(data);
  }
}