import 'package:flutter/material.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  double? _bmiResult;
  String _bmiCategory = "";

  void _calculateBMI() {
    if (_heightController.text.isEmpty || _weightController.text.isEmpty)
      return;

    double heightCm = double.parse(_heightController.text);
    double weightKg = double.parse(_weightController.text);
    double heightM = heightCm / 100;

    setState(() {
      _bmiResult = weightKg / (heightM * heightM);
      if (_bmiResult! < 18.5) {
        _bmiCategory = "Underweight";
      } else if (_bmiResult! >= 18.5 && _bmiResult! < 24.9) {
        _bmiCategory = "Normal Weight";
      } else if (_bmiResult! >= 25 && _bmiResult! < 29.9) {
        _bmiCategory = "Overweight";
      } else {
        _bmiCategory = "Obesity";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          "METRICS", // Shortened for a punchier, editorial look
          style: TextStyle(
            color: Colors.white,
            letterSpacing: 4.0,
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "BODY MASS INDEX",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 12,
                letterSpacing: 2.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // Age and Weight Side-by-Side
            Row(
              children: [
                Expanded(
                  child: _buildPanelInput(
                    "AGE",
                    "Yrs",
                    _ageController,
                    Icons.person,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildPanelInput(
                    "WEIGHT",
                    "Kg",
                    _weightController,
                    Icons.monitor_weight,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Height Full Width
            _buildPanelInput("HEIGHT", "Cm", _heightController, Icons.height),
            const SizedBox(height: 30),

            // Calculate Button
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B0000), // Blood Red
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 5,
                  shadowColor: const Color(0xFF8B0000).withOpacity(0.5),
                ),
                onPressed: _calculateBMI,
                child: const Text(
                  "CALCULATE",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    letterSpacing: 3.0,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Result Section
            if (_bmiResult != null) _buildResultCard(),

            // If no result yet, show the scale guide to fill the screen beautifully
            if (_bmiResult == null) _buildScaleGuide(),
          ],
        ),
      ),
    );
  }

  // A completely new, custom Input Widget that looks like a control panel
  Widget _buildPanelInput(
    String title,
    String suffix,
    TextEditingController controller,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF2C2C2C), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.grey.shade500, size: 18),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey.shade400,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                  decoration: const InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    border: InputBorder.none,
                    hintText: "0",
                    hintStyle: TextStyle(color: Color(0xFF3A3A3A)),
                  ),
                ),
              ),
              Text(
                suffix,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2C2C2C), Color(0xFF000000)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF8B0000), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8B0000).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            "YOUR VITALITY",
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade400,
              letterSpacing: 3.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            _bmiResult!.toStringAsFixed(1),
            style: const TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            decoration: BoxDecoration(
              color: _bmiCategory == "Normal Weight"
                  ? Colors.white
                  : const Color(0xFF8B0000),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _bmiCategory.toUpperCase(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: _bmiCategory == "Normal Weight"
                    ? Colors.black
                    : Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // A subtle UI element to make the screen look full before calculating
  Widget _buildScaleGuide() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(color: Colors.grey.shade800, thickness: 1),
        const SizedBox(height: 20),
        const Text(
          "SCALE REFERENCE",
          style: TextStyle(
            color: Colors.white54,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
          ),
        ),
        const SizedBox(height: 15),
        _buildScaleRow("< 18.5", "Underweight", Colors.grey.shade500),
        _buildScaleRow("18.5 - 24.9", "Normal", Colors.white),
        _buildScaleRow("25.0 - 29.9", "Overweight", Colors.grey.shade500),
        _buildScaleRow("> 30.0", "Obesity", const Color(0xFF8B0000)),
      ],
    );
  }

  Widget _buildScaleRow(String range, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            range,
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 14,
              fontFamily: 'monospace',
            ),
          ),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
