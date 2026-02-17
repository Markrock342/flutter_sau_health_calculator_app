import 'package:flutter/material.dart';

class BmiUi extends StatefulWidget {
  const BmiUi({super.key});

  @override
  State<BmiUi> createState() => _BmiUiState();
}

class _BmiUiState extends State<BmiUi> {
  final TextEditingController weightCtrl = TextEditingController();
  final TextEditingController heightCtrl = TextEditingController();
  double bmi = 0.0;

  void _calculateBmi() {
    final w = double.tryParse(weightCtrl.text.replaceAll(',', '.')) ?? 0.0;
    final hCm = double.tryParse(heightCtrl.text.replaceAll(',', '.')) ?? 0.0;
    if (w <= 0 || hCm <= 0) return;
    final h = hCm / 100.0;
    setState(() {
      bmi = w / (h * h);
    });
  }

  void _clear() {
    weightCtrl.clear();
    heightCtrl.clear();
    setState(() => bmi = 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 12.0),
              Text(
                'คำนวณหาดัชนีมวลกาย (BMI)',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12.0),
              Center(
                child: Image.asset(
                  'assets/images/bmi.png',
                  width: 96.0,
                  height: 96.0,
                ),
              ),
              SizedBox(height: 18.0),
              
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'น้ำหนัก (kg.)',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(height: 8.0),
              TextField(
                controller: weightCtrl,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: 'กรอกน้ำหนักของคุณ',
                  hintStyle: TextStyle(color: Colors.black38),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
              SizedBox(height: 12.0),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'ส่วนสูง (cm.)',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(height: 8.0),
              TextField(
                controller: heightCtrl,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: 'กรอกส่วนสูงของคุณ',
                  hintStyle: TextStyle(color: Colors.black38),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
              SizedBox(height: 16.0),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                ),
                onPressed: _calculateBmi,
                child: Text('คำนวณ BMI'),
              ),
              SizedBox(height: 8.0),
              OutlinedButton(onPressed: _clear, child: Text('ล้างข้อมูล')),
              SizedBox(height: 20.0),
              Card(
                color: Colors.grey.shade200,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 24.0,
                    horizontal: 12.0,
                  ),
                  child: Column(
                    children: [
                      Text('BMI', style: TextStyle(color: Colors.black54)),
                      SizedBox(height: 8.0),
                      Text(
                        bmi > 0 ? bmi.toStringAsFixed(2) : '0.00',
                        style: TextStyle(
                          fontSize: 28.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
