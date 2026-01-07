class BangunDatarState {
  final String panjang;
  final String lebar;
  final String luas;
  final String keliling;

  BangunDatarState({
    this.panjang = '',
    this.lebar = '',
    this.luas = '',
    this.keliling = '',
  });

  BangunDatarState copyWith({
    String? panjang,
    String? lebar,
    String? luas,
    String? keliling,
  }) {
    return BangunDatarState(
      panjang: panjang ?? this.panjang,
      lebar: lebar ?? this.lebar,
      luas: luas ?? this.luas,
      keliling: keliling ?? this.keliling,
    );
  }
}