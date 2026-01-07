import 'package:flutter/material.dart';
import 'package:latihan_mobile2026/event/bangun_datar_event.dart';
import 'package:latihan_mobile2026/state/bangun_datar_state.dart';

class BangunDatarBloc extends ChangeNotifier {
  BangunDatarState _state = BangunDatarState();

  BangunDatarState get state => _state;

  void dispatch(BangunDatarEvent event) {
    if (event is UpdatePanjangEvent) {
      _onUpdatePanjang(event);
    } else if (event is UpdateLebarEvent) {
      _onUpdateLebar(event);
    } else if (event is HitungLuasEvent) {
      _onHitungLuas(event);
    } else if (event is HitungKelilingEvent) {
      _onHitungKeliling(event);
    } else if (event is ResetEvent) {
      _onReset(event);
    }
  }

  void _onUpdatePanjang(UpdatePanjangEvent event) {
    _state = _state.copyWith(panjang: event.panjang);
    notifyListeners();
  } 

  void _onUpdateLebar(UpdateLebarEvent event) {
    _state = _state.copyWith(lebar: event.lebar);
    notifyListeners();
  }

  void _onHitungLuas(HitungLuasEvent event) {
    try {
      double p = double.parse(_state.panjang);
      double l = double.parse(_state.lebar);
      double hasil = p *l;
      _state = _state.copyWith(luas: hasil.toStringAsFixed(2));
      notifyListeners();
    } catch (e) {
      _state = _state.copyWith(luas: 'Input tidak valid');
      notifyListeners();
    }
  }

  void _onHitungKeliling(HitungKelilingEvent event) {
    try {
      double p = double.parse(_state.panjang);
      double l = double.parse(_state.lebar);
      double hasil = 2 * (p *l);
      _state = _state.copyWith(keliling: hasil.toStringAsFixed(2));
      notifyListeners();
    } catch (e) {
      _state = _state.copyWith(keliling: 'Input tidak valid');
      notifyListeners();
    }
  }
  
  void _onReset(ResetEvent event) {
    _state = BangunDatarState();
    notifyListeners();
  }
}