import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum _JenisKelamin { perempuan, lakiLaki }

class KalkulatorBmi extends StatefulWidget {
  const KalkulatorBmi({super.key});

  @override
  State<KalkulatorBmi> createState() => _KalkulatorBmiState();
}

class _KalkulatorBmiState extends State<KalkulatorBmi> {
  static const _primaryColor = Color(0xFF236B67);
  static const _backgroundColor = Color(0xFFF4F7F6);

  final _tinggiController = TextEditingController();
  final _beratController = TextEditingController();

  _JenisKelamin? _jenisKelamin;
  double? _bmiResult;
  String? _keterangan;
  String? _pesanValidasi;

  @override
  void dispose() {
    _tinggiController.dispose();
    _beratController.dispose();
    super.dispose();
  }

  void _hitung() {
    final tinggi = double.tryParse(_tinggiController.text.replaceAll(',', '.'));
    final berat = double.tryParse(_beratController.text.replaceAll(',', '.'));

    if (_jenisKelamin == null) {
      setState(() {
        _pesanValidasi = 'Pilih jenis kelamin terlebih dahulu.';
        _bmiResult = null;
        _keterangan = null;
      });
      return;
    }

    if (tinggi == null ||
        berat == null ||
        !tinggi.isFinite ||
        !berat.isFinite ||
        tinggi <= 0 ||
        berat <= 0) {
      setState(() {
        _pesanValidasi = 'Masukkan tinggi dan berat badan yang valid.';
        _bmiResult = null;
        _keterangan = null;
      });
      return;
    }

    final tinggiDalamMeter = tinggi / 100;
    final bmi = berat / (tinggiDalamMeter * tinggiDalamMeter);

    setState(() {
      _pesanValidasi = null;
      _bmiResult = bmi;
      _keterangan = switch (bmi) {
        < 18.5 => 'Berat badan kurang',
        < 25 => 'Berat badan ideal',
        < 30 => 'Berat badan berlebih',
        _ => 'Obesitas',
      };
    });
  }

  void _reset() {
    _tinggiController.clear();
    _beratController.clear();
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _jenisKelamin = null;
      _bmiResult = null;
      _keterangan = null;
      _pesanValidasi = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Kalkulator BMI',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Kenali kondisi tubuhmu',
                style: TextStyle(
                  color: Color(0xFF1D3533),
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Masukkan data diri untuk mengetahui indeks massa tubuh.',
                style: TextStyle(
                  color: Color(0xFF697775),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              _buildSectionLabel('Jenis kelamin'),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _buildGenderOption(
                      jenisKelamin: _JenisKelamin.perempuan,
                      label: 'Perempuan',
                      icon: Icons.female_rounded,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildGenderOption(
                      jenisKelamin: _JenisKelamin.lakiLaki,
                      label: 'Laki-laki',
                      icon: Icons.male_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildSectionLabel('Data tubuh'),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1D3533).withValues(alpha: 0.06),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildInput(
                      controller: _tinggiController,
                      label: 'Tinggi badan',
                      suffix: 'cm',
                      icon: Icons.height_rounded,
                    ),
                    const SizedBox(height: 14),
                    _buildInput(
                      controller: _beratController,
                      label: 'Berat badan',
                      suffix: 'kg',
                      icon: Icons.monitor_weight_outlined,
                    ),
                  ],
                ),
              ),
              if (_pesanValidasi != null) ...[
                const SizedBox(height: 12),
                Text(
                  _pesanValidasi!,
                  style: const TextStyle(
                    color: Color(0xFFB3261E),
                    fontSize: 13,
                  ),
                ),
              ],
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: ElevatedButton.icon(
                      onPressed: _hitung,
                      icon: const Icon(Icons.calculate_outlined),
                      label: const Text('Hitung BMI'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryColor,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: OutlinedButton.icon(
                      onPressed: _reset,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Reset'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _primaryColor,
                        minimumSize: const Size.fromHeight(52),
                        side: const BorderSide(color: _primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: _bmiResult == null
                    ? const SizedBox.shrink(key: ValueKey('empty-result'))
                    : _buildResultCard(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF293D3A),
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildGenderOption({
    required _JenisKelamin jenisKelamin,
    required String label,
    required IconData icon,
  }) {
    final isSelected = _jenisKelamin == jenisKelamin;

    return Semantics(
      button: true,
      selected: isSelected,
      child: InkWell(
        onTap: () {
          setState(() {
            _jenisKelamin = jenisKelamin;
            _pesanValidasi = null;
            _bmiResult = null;
            _keterangan = null;
          });
        },
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFE3F1EF) : Colors.white,
            border: Border.all(
              color: isSelected ? _primaryColor : const Color(0xFFE3EAE8),
              width: isSelected ? 1.6 : 1,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: _primaryColor, size: 22),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _primaryColor,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required String suffix,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
      ],
      decoration: InputDecoration(
        labelText: label,
        suffixText: suffix,
        prefixIcon: Icon(icon, color: _primaryColor),
        filled: true,
        fillColor: _backgroundColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
      ),
      onChanged: (_) {
        if (_pesanValidasi != null ||
            _bmiResult != null ||
            _keterangan != null) {
          setState(() {
            _pesanValidasi = null;
            _bmiResult = null;
            _keterangan = null;
          });
        }
      },
    );
  }

  Widget _buildResultCard() {
    final genderLabel = switch (_jenisKelamin) {
      _JenisKelamin.perempuan => 'Perempuan',
      _JenisKelamin.lakiLaki => 'Laki-laki',
      null => '',
    };

    return Container(
      key: const ValueKey('bmi-result'),
      width: double.infinity,
      margin: const EdgeInsets.only(top: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hasil BMI $genderLabel',
            style: const TextStyle(
              color: Color(0xFFD7E9E6),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _bmiResult!.toStringAsFixed(1),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 42,
              height: 1.1,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              _keterangan!,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Kategori BMI dewasa menggunakan rentang yang sama untuk perempuan dan laki-laki.',
            style: TextStyle(
              color: Color(0xFFD7E9E6),
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
