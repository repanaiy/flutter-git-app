import 'package:flutter/material.dart';

// ==========================================
// HALAMAN 1: FORM INPUT
// ==========================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController hargaController = TextEditingController();
  final TextEditingController diskonController = TextEditingController();

  void hitungDanPindahHalaman() {
    double harga = double.tryParse(hargaController.text) ?? 0;
    double diskon = double.tryParse(diskonController.text) ?? 0;

    double nominalDiskon = harga * (diskon / 100);
    double totalBayar = harga - nominalDiskon;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(
          hargaAwal: harga,
          diskonPersen: diskon,
          nominalDiskon: nominalDiskon,
          totalBayar: totalBayar,
        ),
      ),
    );
  }

  @override
  void dispose() {
    hargaController.dispose();
    diskonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Kasir', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Banner Selamat Datang
            Card(
              elevation: 0,
              color: theme.colorScheme.primaryContainer.withOpacity(0.5),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Icon(Icons.calculate_outlined, size: 36),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Masukkan harga barang dan diskon untuk menghitung total.',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Input Harga
            TextField(
              controller: hargaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Harga Barang',
                prefixText: 'Rp ',
                prefixIcon: const Icon(Icons.payments_outlined),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),

            // Input Diskon
            TextField(
              controller: diskonController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Diskon',
                suffixText: '%',
                prefixIcon: const Icon(Icons.percent_outlined),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 32),

            // Tombol Hitung
            FilledButton.icon(
              onPressed: hitungDanPindahHalaman,
              icon: const Icon(Icons.arrow_forward_rounded),
              label: const Text('Hitung Total', style: TextStyle(fontSize: 16)),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// HALAMAN 2: DETAIL / HASIL
// ==========================================
class DetailPage extends StatelessWidget {
  final double hargaAwal;
  final double diskonPersen;
  final double nominalDiskon;
  final double totalBayar;

  const DetailPage({
    super.key,
    required this.hargaAwal,
    required this.diskonPersen,
    required this.nominalDiskon,
    required this.totalBayar,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rincian Pembayaran'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    _buildRow('Harga Awal', 'Rp ${hargaAwal.toStringAsFixed(0)}'),
                    const SizedBox(height: 12),
                    _buildRow(
                      'Diskon (${diskonPersen.toStringAsFixed(0)}%)',
                      '- Rp ${nominalDiskon.toStringAsFixed(0)}',
                      valueColor: Colors.redAccent,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.0),
                      child: Divider(thickness: 1.5),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Bayar',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Rp ${totalBayar.toStringAsFixed(0)}',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.refresh),
                label: const Text('Transaksi Baru', style: TextStyle(fontSize: 16)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 16, color: Colors.black54)),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }
}