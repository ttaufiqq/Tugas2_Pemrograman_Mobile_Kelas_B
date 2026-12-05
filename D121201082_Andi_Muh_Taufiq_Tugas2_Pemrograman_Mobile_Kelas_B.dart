int hitungSubtotal(List<String> belanjaan, Map<String, int> daftarHarga) {
  int subtotal = 0;

  for (String item in belanjaan) {
    if (daftarHarga.containsKey(item)) {
      subtotal += daftarHarga[item]!;
    }
  }

  return subtotal;
}

double tentukanDiskon(int subtotal) {
  if (subtotal >= 200000) {
    return 0.20;
  } else if (subtotal >= 100000) {
    return 0.10;
  } else if (subtotal >= 50000) {
    return 0.05;
  } else {
    return 0.0;
  }
}

double hitungTotalAkhir(int subtotal, double persenDiskon) {
  double potongan = subtotal * persenDiskon;
  return subtotal - potongan;
}

void main() {
  Map<String, int> daftarHarga = {
    'Beras': 65000,
    'Minyak Goreng': 35000,
    'Gula Pasir': 18000,
    'Telur': 30000,
    'Susu': 25000,
  };

  List<String> daftarBelanjaan = [
    'Beras',
    'Minyak Goreng',
    'Telur',
    'Gula Pasir',
  ];

  int subtotal = hitungSubtotal(daftarBelanjaan, daftarHarga);

  double persenDiskon = tentukanDiskon(subtotal);
  bool dapatDiskon = persenDiskon > 0;
  double nominalDiskon = subtotal * persenDiskon;

  double totalAkhir = hitungTotalAkhir(subtotal, persenDiskon);

  print('=== STRUK BELANJA ===');
  for (String item in daftarBelanjaan) {
    int harga = daftarHarga[item] ?? 0;
    print('- $item : Rp$harga');
  }
  print('---------------------');
  print('Subtotal     : Rp$subtotal');
  if (dapatDiskon) {
    print(
      'Diskon (${(persenDiskon * 100).toInt()}%) : -Rp${nominalDiskon.toInt()}',
    );
  } else {
    print('Diskon       : Rp0');
  }
  print('Total Akhir  : Rp${totalAkhir.toInt()}');
}
