import 'package:flutter/material.dart';

enum Gender { male, female }

class BmrUi extends StatefulWidget {
  const BmrUi({super.key});

  @override
  State<BmrUi> createState() => _BmrUiState();
}

class _BmrUiState extends State<BmrUi> {
  Gender selectedGender = Gender.male;
  final TextEditingController weightCtrl = TextEditingController();
  final TextEditingController heightCtrl = TextEditingController();
  final TextEditingController ageCtrl = TextEditingController();
  double bmr = 0.0;

  void _calculateBmr() {
    final w = double.tryParse(weightCtrl.text.replaceAll(',', '.')) ?? 0.0;
    final h = double.tryParse(heightCtrl.text.replaceAll(',', '.')) ?? 0.0;
    final age = double.tryParse(ageCtrl.text.replaceAll(',', '.')) ?? 0.0;
    if (w <= 0 || h <= 0 || age <= 0) return;

    double result;
    if (selectedGender == Gender.male) {
      result = 10 * w + 6.25 * h - 5 * age + 5;
    } else {
      result = 10 * w + 6.25 * h - 5 * age - 161;
    }

    setState(() {
      bmr = result;
    });
  }

  void _clear() {
    weightCtrl.clear();
    heightCtrl.clear();
    ageCtrl.clear();
    setState(() => bmr = 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 4.0),
                  Text(
                    'คำนวณหาค่าอัตราการเผาผลาญพลังงานที่ร่างกายต้องการ (BMR)',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 12.0),
                  Image.asset(
                    'assets/images/bmr.png',
                    width: 96.0,
                    height: 96.0,
                  ),
                  SizedBox(height: 12.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ChoiceChip(
                        label: Text('ชาย'),
                        selected: selectedGender == Gender.male,
                        onSelected: (_) =>
                            setState(() => selectedGender = Gender.male),
                        backgroundColor: Colors.white,
                        selectedColor: Colors.lightBlue.shade100,
                        padding: EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        shape: StadiumBorder(),
                      ),
                      SizedBox(width: 10.0),
                      ChoiceChip(
                        label: Text('หญิง'),
                        selected: selectedGender == Gender.female,
                        onSelected: (_) =>
                            setState(() => selectedGender = Gender.female),
                        backgroundColor: Colors.white,
                        selectedColor: Colors.pink.shade100,
                        padding: EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        shape: StadiumBorder(),
                      ),
                    ],
                  ),
                  SizedBox(height: 14.0),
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
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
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
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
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
                  SizedBox(height: 12.0),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'อายุ (ปี)',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(height: 8.0),
                  TextField(
                    controller: ageCtrl,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      hintText: 'กรอกอายุของคุณ',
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
                  SizedBox(height: 18.0),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        shape: StadiumBorder(),
                        minimumSize: Size(double.infinity, 48),
                        elevation: 6,
                      ),
                      onPressed: _calculateBmr,
                      child: Text('คำนวณ BMR'),
                    ),
                  ),
                  SizedBox(height: 10.0),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _clear,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade300,
                        foregroundColor: Colors.black54,
                        shape: StadiumBorder(),
                        minimumSize: Size(double.infinity, 46),
                        elevation: 0,
                      ),
                      child: Text('ล้างข้อมูล'),
                    ),
                  ),
                  SizedBox(height: 18.0),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: 26.0,
                      horizontal: 12.0,
                    ),
                    child: Column(
                      children: [
                        Text('BMR', style: TextStyle(color: Colors.black54)),
                        SizedBox(height: 8.0),
                        Text(
                          bmr > 0 ? bmr.toStringAsFixed(2) : '0.00',
                          style: TextStyle(
                            fontSize: 28.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),
                        SizedBox(height: 6.0),
                        Text(
                          'kcal/day',
                          style: TextStyle(color: Colors.black45),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.0),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
