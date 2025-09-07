import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final int height;
  final int weight;

  const ResultScreen({super.key, required this.weight, required this.height});

  @override
  Widget build(BuildContext context) {
    double finalHeight = height / 100;
    double bmiValue = weight / (finalHeight * finalHeight);

    var result = bmiText(bmiValue);

    return Scaffold(
      backgroundColor: const Color(0xff1C1C2E),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("BMI Calculator", style: TextStyle(fontSize: 25)),
        backgroundColor: const Color(0xff333244),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your Result",
              style: TextStyle(
                color: Colors.white,
                fontSize: 42,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 50),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: const Color(0xff333244),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    result.text,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: result.color,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text(
                    bmiValue.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 55,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text(
                    result.description,
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.grey[300],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: InkWell(
        onTap: (){Navigator.pop(context);},
        child: Container(
          width: double.infinity,
          height: 100,
          color: Colors.red,
          alignment: Alignment.center,

          child: Text(
            "Re_CALCULATE",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  BMiResult bmiText(double value) {
    if (value <= 18) {
      return BMiResult(
        text: "UnderWeight",
        description:
            "Eat a balanced, calorie-dense diet.\n- Don’t skip meals.\n- Include nuts, dairy, and whole grains.\n- Exercise moderately to build muscle.\n- Consult a doctor if BMI is very low.",
        color: Colors.yellow,
      );
    } else if (value > 18.5 && value <= 24.9) {
      return BMiResult(
        text: "Normal",
        description:
            "Maintain your current lifestyle.\n- Keep eating a balanced diet.\n- Exercise regularly (cardio + strength).\n- Monitor your weight to stay in range.",
        color: Colors.green,
      );
    } else if (value > 25 && value <= 39.9) {
      return BMiResult(
        text: "OverWeight",
        description:
            "Reduce high-calorie and sugary foods.\n- Focus on portion control.\n- Increase daily activity (walking, cycling, gym).\n- Aim to lose weight gradually.\n- Seek guidance if BMI keeps rising.",
        color: Colors.orange,
      );
    } else {
      return BMiResult(
        text: "Obese",
        description:
            "Prioritize health over appearance.\n- Follow a structured weight loss program.\n- Avoid crash diets, aim for sustainable changes.\n- Exercise regularly, start light and build up.\n- Check with a doctor (risk of diabetes, hypertension).\n- Consider professional support.",
        color: Colors.red,
      );
    }
  }
}

class BMiResult {
  String text;
  String description;
  Color color;

  BMiResult({
    required this.text,
    required this.description,
    required this.color,
  });
}
