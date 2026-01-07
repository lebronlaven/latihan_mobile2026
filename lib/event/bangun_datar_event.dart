abstract class BangunDatarEvent {}

class UpdatePanjangEvent extends BangunDatarEvent {
  final String panjang;
  UpdatePanjangEvent(this.panjang);
}

class UpdateLebarEvent extends BangunDatarEvent {
  final String lebar;
  UpdateLebarEvent(this.lebar);
}

class HitungLuasEvent extends BangunDatarEvent {}

class HitungKelilingEvent extends BangunDatarEvent {}

class ResetEvent extends BangunDatarEvent {}