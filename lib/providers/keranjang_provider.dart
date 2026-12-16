import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../models/keranjang_item.dart';

class KeranjangProvider extends ChangeNotifier {
  KeranjangProvider({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _auth = auth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance {
    final authInstance = _auth;

    if (authInstance != null) {
      _uid = authInstance.currentUser?.uid;

      if (_uid != null) {
        unawaited(_muatKeranjang(_uid!));
      }

      _authSubscription = authInstance.authStateChanges().listen(
        _saatAkunBerubah,
      );
    }
  }

  /// Constructor khusus pengujian tanpa Firebase.
  KeranjangProvider.forTesting() : _auth = null, _firestore = null;

  final FirebaseAuth? _auth;
  final FirebaseFirestore? _firestore;

  final List<KeranjangItem> _items = [];

  StreamSubscription<User?>? _authSubscription;

  String? _uid;

  int _generasiMuat = 0;
  int _versiLokal = 0;

  bool _sedangMemuat = false;

  Future<void> _antreanSimpan = Future<void>.value();

  List<KeranjangItem> get items => List.unmodifiable(_items);

  bool get kosong => _items.isEmpty;

  int get jumlahItem => _items.fold(0, (jumlah, item) => jumlah + item.jumlah);

  int get total => _items.fold(0, (jumlah, item) => jumlah + item.subtotal);

  bool get adaCustom => _items.any((item) => item.produk.kategori == 'Custom');

  bool get sedangMemuat => _sedangMemuat;

  void _saatAkunBerubah(User? user) {
    final uidBaru = user?.uid;

    if (_uid == uidBaru) return;

    _uid = uidBaru;
    _generasiMuat++;
    _versiLokal++;

    _items.clear();

    _sedangMemuat = uidBaru != null;
    notifyListeners();

    if (uidBaru != null) {
      unawaited(_muatKeranjang(uidBaru));
    }
  }

  Future<void> _muatKeranjang(String uid) async {
    final firestore = _firestore;
    if (firestore == null) return;

    final generasi = ++_generasiMuat;
    final versiSaatMulai = _versiLokal;

    _sedangMemuat = true;
    notifyListeners();

    try {
      final dokumen = await firestore.collection('carts').doc(uid).get();

      if (_uid != uid || generasi != _generasiMuat) return;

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

  void _jadwalkanSimpan() {
    final uid = _uid;
    final firestore = _firestore;

    if (uid == null || firestore == null) return;

    final salinan = _items.map((item) => item.toJson()).toList();

    _antreanSimpan = _antreanSimpan
        .catchError((Object error) {
          debugPrint('Antrean simpan sebelumnya gagal: $error');
        })
        .then((_) async {
          if (_uid != uid) return;

          await firestore.collection('carts').doc(uid).set({
            'items': salinan,
            'updatedAt': FieldValue.serverTimestamp(),
          });
        })
        .catchError((Object error) {
          debugPrint('Gagal menyimpan keranjang: $error');
        });
  }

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

  void hapus(KeranjangItem item) {
    _items.remove(item);

    _versiLokal++;
    notifyListeners();
    _jadwalkanSimpan();
  }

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
