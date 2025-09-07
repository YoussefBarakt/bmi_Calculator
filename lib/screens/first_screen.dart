import 'package:flutter/material.dart';
import 'package:second_project/screens/Result_Screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  bool isMale = false;

  final double minHeight = 50.0;
  final double maxHeight = 220.0;
  late double sliderValue;

  int weight = 60;
  int age = 26;

  @override
  void initState() {
    super.initState();
    sliderValue = (minHeight + maxHeight) / 2; // يبدأ من النص
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 10, // like shadow
        title: Text("BMI Calculator", style: TextStyle(fontSize: 25)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        isMale = true;
                      });
                    },
                    child: Container(
                      width: 155,
                      height: 180,
                      decoration: BoxDecoration(
                        color: isMale ? Colors.pink : Color(0xff24263B),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.male, color: Colors.white, size: 150),
                          Text(
                            "Male",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 9),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        isMale = false;
                      });
                    },
                    child: Container(
                      width: 155,
                      height: 180,
                      decoration: BoxDecoration(
                        color: isMale ? Color(0xff24263B) : Colors.pink,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.female, color: Colors.white, size: 150),
                          Text(
                            "Female",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            Container(
              width: double.infinity,
              height: 189,
              decoration: BoxDecoration(
                color: Color(0XFF333244),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Height",
                    style: TextStyle(
                      fontSize: 25,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: sliderValue.toInt().toString(),
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(
                          text: " cm",
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: Colors.red,
                      thumbColor: Colors.red,
                    ),
                    child: Slider(
                      min: minHeight,
                      max: maxHeight,
                      value: sliderValue,
                      onChanged: (value) {
                        setState(() {
                          sliderValue = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 21),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 189,
                      decoration: BoxDecoration(
                        color: Color(0XFF333244),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Weight",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "$weight",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 12),
                          SizedBox(
                            height: 40,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                FloatingActionButton(
                                  heroTag: "weightMinus",
                                  mini: true,
                                  backgroundColor: Color(0xff8B8C9E),
                                  onPressed: () {
                                    setState(() {
                                      if(weight!=0) {
                                        weight--;
                                      }
                                    });
                                  },
                                  child: Icon(Icons.remove, color: Colors.white),
                                ),
                                SizedBox(width: 20),
                                FloatingActionButton(
                                  heroTag: "weightPlus",
                                  mini: true,
                                  backgroundColor: Color(0xff8B8C9E),
                                  onPressed: () {
                                    setState(() {

                                        weight++;

                                    });
                                  },
                                  child: Icon(Icons.add, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      height: 189,
                      decoration: BoxDecoration(
                        color: Color(0XFF333244),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Age",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "$age",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 12),
                          SizedBox(
                            height: 40,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                FloatingActionButton(
                                  heroTag: "ageMinus",
                                  mini: true,
                                  backgroundColor: Color(0xff8B8C9E),
                                  onPressed: () {
                                    setState(() {
                                      if(age!=0) {
                                        age--;
                                      }
                                    });
                                  },
                                  child: Icon(Icons.remove, color: Colors.white),
                                ),
                                SizedBox(width: 20),
                                FloatingActionButton(
                                  heroTag: "agePlus",
                                  mini: true,
                                  backgroundColor: Color(0xff8B8C9E),
                                  onPressed: () {
                                    setState(() {
                                      age++;
                                    });
                                  },
                                  child: Icon(Icons.add, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: InkWell(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>ResultScreen(
            height: sliderValue.toInt(),
            weight: weight,
          )));
        },
        child: Container(
        width: double.infinity,
        height: 100,
        color: Colors.red,
          alignment: Alignment.center,

          child: Text(
            "CALCULATE",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,

            ),
          ),

      ),
      )
    );
  }
}
