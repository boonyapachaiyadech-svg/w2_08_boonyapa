import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController _cController = TextEditingController();

  double c = 0;
  double fahrenheit = 0;

  void calculate() {
    c = double.tryParse(_cController.text) ?? 0;

    print("Celsius = $c");

    setState(() {
      fahrenheit = (9/5*c) + 32;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Container(
        color: const Color(0xFFA59F8), // ปรับพื้นหลังเป็นม่วงพาสเทลอ่อนมากๆ สบายตาขึ้น
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 2, // ลดความหนาของเงาลง ให้ดูนุ่ม ไม่แข็ง
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20), // เพิ่มความโค้งมนเล็กน้อย
              ),
              child: Padding(
                padding: const EdgeInsets.all(24), // เพิ่มพื้นที่หายใจภายในการ์ด
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.thermostat_rounded, // ใช้ไอคอนเวอร์ชันขอบมน
                      size: 64,
                      color: Colors.deepPurple,
                    ),
                    const SizedBox(height: 12),

                    const Text(
                      'คำนวณเซลเซียสเป็นฟาเรนไฮต์',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3142), // เปลี่ยนสีข้อความจากดำสนิทเป็นเทาเข้ม
                      ),
                    ),

                    const SizedBox(height: 24),

                    TextField(
                      controller: _cController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'องศาเซลเซียส',
                        prefixIcon: const Icon(Icons.thermostat, color: Colors.deepPurple),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16), // ปรับขอบมนให้รับกับการ์ด
                        ),
                        focusedBorder: OutlineInputBorder( // เพิ่มเส้นเน้นเวลาแตะพิมพ์
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      onPressed: calculate,
                      icon: const Icon(Icons.calculate),
                      label: const Text("คำนวณ"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        elevation: 0, // ปรับปุ่มให้เป็น Flat Look ทันสมัย
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      "ฟาเรนไฮต์ = ${fahrenheit.toStringAsFixed(2)} °F",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple, // เปลี่ยนจากสีแดงเป็นม่วง ให้คุมโทนเดียวกันทั้งหน้า
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
