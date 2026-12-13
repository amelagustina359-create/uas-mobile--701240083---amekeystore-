import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../models/keranjang_item.dart';

/// Keranjang belanja yang disimpan berdasarkan UID pembeli di Firestore.
class KeranjangProvider extends ChangeNotifier {
  KeranjangProvider({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _auth = auth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance {
    _uid = _auth.currentUser?.uid;

    // Muat keranjang akun yang sedang login.
    if (_uid != null) {
      unawaited(_muatKeranjang(_uid!));
    }

    // Pantau perubahan akun login/logout.
    _authSubscription = _auth.authStateChanges().listen(_saatAkunBerubah);
  }

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  final List<KeranjangItem> _items = [];

  StreamSubscription<User?>? _authSubscription;

  String? _uid;

  int _generasiMuat = 0;
  int _versiLokal = 0;

  bool _sedangMemuat = false;

  // Menjaga agar proses simpan berjalan berurutan.
  Future<void> _antreanSimpan = Future<void>.value();

  List<KeranjangItem> get items => List.unmodifiable(_items);

  bool get kosong => _items.isEmpty;

  int get jumlahItem => _items.fold(0, (jumlah, item) => jumlah + item.jumlah);

  int get total => _items.fold(0, (jumlah, item) => jumlah + item.subtotal);

  bool get adaCustom => _items.any((item) => item.produk.kategori == 'Custom');

  bool get sedangMemuat => _sedangMemuat;

  /// Dipanggil ketika pembeli login atau logout.
  void _saatAkunBerubah(User? user) {
    final uidBaru = user?.uid;

    if (_uid == uidBaru) return;

    _uid = uidBaru;
    _generasiMuat++;
    _versiLokal++;

    // Kosongkan tampilan akun sebelumnya agar tidak tercampur.
    _items.clear();

    _sedangMemuat = uidBaru != null;
    notifyListeners();

    if (uidBaru != null) {
      unawaited(_muatKeranjang(uidBaru));
    }
  }

  /// Mengambil keranjang sesuai UID pembeli.
  Future<void> _muatKeranjang(String uid) async {
    final generasi = ++_generasiMuat;
    final versiSaatMulai = _versiLokal;

    _sedangMemuat = true;
    notifyListeners();

    try {
      final dokumen = await _firestore.collection('carts').doc(uid).get();

      // Abaikan hasil jika akun sudah berubah.
      if (_uid != uid || generasi != _generasiMuat) return;

      // Jangan menimpa perubahan lokal yang terjadi saat pemuatan.
      if (_versiLokal == versiSaatMulai) {
        final data = dokumen.data();
        final daftar = data?['items'];

        _items.clear();

        if (daftar is List) {
          for (final dataItem in daftar) {
            try {
              if (dataItem is Map) {
                final item = KeranjangItem.fromJson(
                  Map<String, dynamic>.from(dataItem),
                );

                if (item.jumlah > 0) {
                  _items.add(item);
                }
              }
            } catch (e) {
              debugPrint('Item keranjang tidak dapat dibaca: $e');
            }
          }
        }
      } else {
        // Ada perubahan lokal ketika data sedang dimuat.
        _jadwalkanSimpan();
      }
    } catch (e) {
      debugPrint('Gagal memuat keranjang: $e');
    } finally {
      if (_uid == uid && generasi == _generasiMuat) {
        _sedangMemuat = false;
        notifyListeners();
      }
    }
  }

  /// Menjadwalkan penyimpanan keranjang ke Firestore.
  void _jadwalkanSimpan() {
    final uid = _uid;

    // Jangan menyimpan keranjang jika belum ada akun login.
    if (uid == null) return;

    final salinan = _items.map((item) => item.toJson()).toList();

    _antreanSimpan = _antreanSimpan
        .catchError((Object error) {
          debugPrint('Antrean simpan sebelumnya gagal: $error');
        })
        .then((_) async {
          // Jangan sampai data akun lama masuk ke akun baru.
          if (_uid != uid) return;

          await _firestore.collection('carts').doc(uid).set({
            'items': salinan,
            'updatedAt': FieldValue.serverTimestamp(),
          });
        })
        .catchError((Object error) {
          debugPrint('Gagal menyimpan keranjang: $error');
        });
  }

  /// Menambah produk ke keranjang.
  void tambah(KeranjangItem item) {
    final indeks = _items.indexWhere((e) => e.kunci == item.kunci);

    if (indeks >= 0) {
      _items[indeks].jumlah += item.jumlah;
    } else {
      _items.add(item);
    }

    _versiLokal++;
    notifyListeners();
    _jadwalkanSimpan();
  }

  /// Mengubah jumlah produk.
  void ubahJumlah(KeranjangItem item, int jumlah) {
    if (jumlah <= 0) {
      hapus(item);
      return;
    }

    item.jumlah = jumlah;

    _versiLokal++;
    notifyListeners();
    _jadwalkanSimpan();
  }

  /// Menghapus satu produk.
  void hapus(KeranjangItem item) {
    _items.remove(item);

    _versiLokal++;
    notifyListeners();
    _jadwalkanSimpan();
  }

  /// Mengosongkan keranjang setelah checkout berhasil.
  void kosongkan() {
    _items.clear();

    _versiLokal++;
    notifyListeners();
    _jadwalkanSimpan();
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}
