import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';
import 'package:fl_chart/fl_chart.dart';

class Home0Page extends StatefulWidget {
  const Home0Page({super.key});

  @override
  State<Home0Page> createState() => _Home0PageState();
}

class _Home0PageState extends State<Home0Page> {
  final String userName = "Joaquín"; // Could be dynamic
  final Color cardColor = AppColors.black;
  final Color greetingColor = AppColors.primary;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.black,
          leading: Icon(Icons.arrow_back_ios_new, color: AppColors.primary),
          actions: [
            Icon(Icons.edit, color: AppColors.primary),
            const SizedBox(width: 16),
          ],
        ),
        body: Column(
          children: [
            // Header section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Row(
                  children: [
                    const SizedBox(width: 16),
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.transparent,
                      backgroundImage: NetworkImage(
                        "https://tse3.mm.bing.net/th/id/OIP.kN8tEO6_wPf1PMEofLrdTgHaGh?cb=thfvnext&rs=1&pid=ImgDetMain&o=7&rm=3",
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: commonText(
                        '${"Hello".tr} $userName!',
                        size: 24,
                        color: greetingColor,
                        isBold: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Status title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(children: [commonText("Estatus general", size: 18)]),
            ),

            // Status card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatusItem("0", "Completados"),
                  _buildVerticalDivider(),
                  _buildStatusItem("0", "Cancelados"),
                  _buildVerticalDivider(),
                  _buildStatusItem("0", "Siguientes"),
                ],
              ),
            ),

            // Tab bar
            TabBar(
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.black,
              tabs: const [Tab(text: "Balance"), Tab(text: "Estadísticas")],
            ),

            // Expanded so TabBarView fills available space
            Expanded(
              child: TabBarView(
                children: [_buildInfoBox(), buildDashboardPage(context)],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusItem(String count, String label) {
    return Column(
      children: [
        commonText(count, size: 24, isBold: true),
        const SizedBox(height: 5),
        commonText(label, size: 14),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(height: 40, width: 1, color: Colors.grey);
  }

  Widget _buildInfoBox() {
    return SingleChildScrollView(
      // <-- lets content scroll if it grows
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFB28DFF),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            commonText(
              "No has publicado ningún servicio.",
              size: 18,
              color: const Color(0xFFE9FFAE),
              isBold: true,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            commonText(
              "No hay información para mostrar.",
              color: const Color(0xFFE9FFAE),
              textAlign: TextAlign.center,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () {
                    // Add your action here
                  },
                  icon: const Icon(
                    Icons.add_box_outlined,
                    color: Color(0xFFE9FFAE),
                    size: 24,
                  ),
                  label: commonText(
                    "Publicar ahora",
                    color: const Color(0xFFE9FFAE),
                    size: 16,
                    isBold: true,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// The Dashboard page returned as a function
Widget buildDashboardPage(BuildContext context) {
  final Color cardColor = Color(0xFF12131F);
  final Color blueColor = Color(0xFFB19AFF);

  final Color lightGreenColor = Color(0xFFD7E299);
  final Color orangeColor = Color(0xFFF7B94B);
  final Color redColor = Color(0xFFF36B5E);

  Widget _buildPeriodButton(String text, {bool selected = false}) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        color:
            selected ? Colors.blueAccent.withOpacity(0.5) : Colors.transparent,
        borderRadius: BorderRadius.circular(50),
      ),
      child: commonText(text, isBold: true, color: Colors.black),
    );
  }

  Widget _buildCard({
    required String title1,
    required String value1,
    required String title2,
    required String value2,
    required Color purpleColor,
    required double width,
  }) {
    return Container(
      width: width,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          commonText(title1, color: AppColors.primary),
          SizedBox(height: 6),
          commonText(value1, color: purpleColor, size: 22, isBold: true),
          Divider(color: AppColors.primary),
          commonText(title2, color: AppColors.primary),
          SizedBox(height: 6),
          commonText(value2, color: purpleColor, size: 22, isBold: true),
        ],
      ),
    );
  }

  Widget _buildSingleCard({
    required String title,
    required String value,
    required Color purpleColor,
    required double width,
  }) {
    return Container(
      width: width,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          commonText(title, color: AppColors.primary),
          SizedBox(height: 6),
          commonText(value, color: purpleColor, size: 22, isBold: true),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          SizedBox(width: 8),
          commonText(text,),
        ],
      ),
    );
  }

  return Scaffold(
    body: SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Top Chart Selector
            SizedBox(height: 12),

            // First Line Chart (Placeholder)
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    color: AppColors.black,
                    height: 240,
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: LineChart(
                      curve: Curves.bounceIn,
                      LineChartData(
                        backgroundColor: AppColors.black,

                        gridData: FlGridData(show: true),
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,

                              interval: 1,
                              getTitlesWidget: (value, _) {
                                const months = [
                                  'ENE',
                                  'FEB',
                                  'MAR',
                                  'ABR',
                                  'MAY',
                                  'JUN',
                                  'JUL',
                                  'AGO',
                                  'SEP',
                                  'OCT',
                                  'NOV',
                                ];
                                if (value >= 0 && value < months.length) {
                                  return Center(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 8.0,
                                      ),
                                      child: commonText(
                                        months[value.toInt()],
                                        color: blueColor,
                                      ),
                                    ),
                                  );
                                }
                                return const SizedBox.shrink();
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        lineBarsData: [
                          LineChartBarData(
                            spots: [
                              FlSpot(0, 7),
                              FlSpot(1, 6),
                              FlSpot(2, 6.3),
                              FlSpot(3, 5.5),
                              FlSpot(4, 5.6),
                              FlSpot(5, 5.3),
                              FlSpot(6, 5.0),
                              FlSpot(7, 4.6),
                              FlSpot(8, 4.3),
                              FlSpot(9, 3.8),
                              FlSpot(10, 3.5),
                            ],
                            isCurved: true,
                            color: Color(0xFFBBD77A),
                            barWidth: 3,
                            belowBarData: BarAreaData(show: false),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    margin: EdgeInsets.only(top: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildPeriodButton("Semanal", selected: false),
                        _buildPeriodButton("Mensual", selected: false),
                        _buildPeriodButton("Anual", selected: true),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 12),

            // Cards Row 1 and 2
            SizedBox(
              height: 165,
              child: Row(
                spacing: 12,

                children: [
                  _buildCard(
                    title1: "Ingresos brutos",
                    value1: "\$6,200",
                    title2: "Ingresos netos",
                    value2: "\$4,278",
                    purpleColor: blueColor,
                    width: (MediaQuery.of(context).size.width - 48) / 2,
                  ),
                  Column(
                    spacing: 8,
                    children: [
                      _buildSingleCard(
                        title: "Comisión de plataforma",
                        value: "\$930",
                        purpleColor: blueColor,
                        width: (MediaQuery.of(context).size.width - 48) / 2,
                      ),

                      _buildSingleCard(
                        title: "Impuestos aplicados",
                        value: "\$992",
                        purpleColor: blueColor,
                        width: (MediaQuery.of(context).size.width - 48) / 2,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 12),

            // Second Line Chart (Placeholder)
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: LineChart(
                    curve: Curves.bounceIn,
                    LineChartData(
                      backgroundColor: AppColors.black,

                      gridData: FlGridData(show: true),
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,

                            interval: 1,
                            getTitlesWidget: (value, _) {
                              const months = [
                                'ENE',
                                'FEB',
                                'MAR',
                                'ABR',
                                'MAY',
                                'JUN',
                                'JUL',
                                'AGO',
                                'SEP',
                                'OCT',
                                'NOV',
                              ];
                              if (value >= 0 && value < months.length) {
                                return Center(
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: commonText(
                                      months[value.toInt()],
                                      color: blueColor,
                                    ),
                                  ),
                                );
                              }
                              return const SizedBox.shrink();
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        topTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                      ),
                      lineBarsData: [
                        LineChartBarData(
                          spots: [
                            FlSpot(0, 2),
                            FlSpot(1, 2.2),
                            FlSpot(2, 2.5),
                            FlSpot(3, 3.0),
                            FlSpot(4, 3.5),
                            FlSpot(5, 4.0),
                            FlSpot(6, 4.5),
                            FlSpot(7, 5.0),
                            FlSpot(8, 5.1),
                            FlSpot(9, 5.2),
                            FlSpot(10, 5.5),
                          ],
                          isCurved: true,
                          color: blueColor,
                          barWidth: 3,
                          belowBarData: BarAreaData(show: false),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 12),

            // Donut Chart for Servicios populares
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: CustomPaint(
                    painter: DonutChartPainter(),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          commonText(
                            'No.',
                            size: 16,
                            isBold: true,
                            textAlign: TextAlign.center,
                          ),
                          commonText("Servicios", size: 10),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      commonText(
                        "Servicios populares",
                        size: 16,
                        fontWeight: FontWeight.w500
                      ),
                      SizedBox(height: 8),
                      _buildLegendItem(lightGreenColor, "Servicio popular 1"),
                      _buildLegendItem(blueColor, "Servicio popular 2"),
                      _buildLegendItem(blueColor, "Servicio popular 3"),
                      _buildLegendItem(Colors.indigo, "Servicio popular 4"),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 24),

            // Customer satisfaction gauge
            Column(
              children: [
                SizedBox(
                  width: 300,
                  height: 140,
                  child: CustomPaint(
                    painter: GaugePainter(
                      greenColor: blueColor,
                      orangeColor: orangeColor,
                      redColor: redColor,
                      purpleColor: blueColor,
                    ),
                  ),
                ),
                commonText(
                  'Satisfacción del cliente',
            
                  isBold: true,
                  size: 18,
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    final icons = [
                      Icons.star_border,
                      Icons.star_border,
                      Icons.star,
                      Icons.star,
                      Icons.star,
                    ];
                    final colors = [
                      Colors.red,
                      Colors.orange,
                      Colors.yellow,
                      Colors.lightGreenAccent,
                      Colors.greenAccent,
                    ];
                    return Icon(icons[index], color: colors[index], size: 18);
                  }),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}


class DonutChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2);

    final strokeWidth = 30.0;

    final colors = [
      Color(0xFFD7E299),
      Color(0xFFBBD77A),
      Color(0xFFB19AFF),
      Colors.indigo,
    ];

    final angles = [0.25, 0.30, 0.20, 0.25];

    double startAngle = -pi / 2;

    final paint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth;

    for (int i = 0; i < colors.length; i++) {
      final sweepAngle = 2 * pi * angles[i];
      paint.color = colors[i];
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class GaugePainter extends CustomPainter {
  final Color greenColor;
  final Color orangeColor;
  final Color redColor;
  final Color purpleColor;

  GaugePainter({
    required this.greenColor,
    required this.orangeColor,
    required this.redColor,
    required this.purpleColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = min(size.width / 2, size.height);

    final strokeWidth = 80.0;
    final paint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.butt;

    final totalAngle = pi;
    final segments = 5;
    final segmentAngle = totalAngle / segments;

    final colors = [
      redColor,
      orangeColor,
      Colors.yellow,
      greenColor,
      purpleColor,
    ];

    double startAngle = pi;

    for (int i = 0; i < segments; i++) {
      paint.color = colors[i];
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
        startAngle + i * segmentAngle,
        segmentAngle - 0.04,
        false,
        paint,
      );
    }

    // Draw pointer (fixed position for demo)
   // Draw pointer needle (like a speedometer needle)


// Example: Value from 0 to 100 (you can pass it as a param)
double satisfactionPercentage = 75; // For example
double angle = pi + (pi * (satisfactionPercentage / 100)); // Maps 0–100 to π–2π
final pointerPaint = Paint()
  ..color = Colors.black
  ..style = PaintingStyle.fill;

// Needle parameters
final needleLength = radius -16;  // Length of the needle
final baseWidth = 10.0;           // Width of the needle base

// Calculate needle tip position
final tip = Offset(
  center.dx + needleLength * cos(angle),
  center.dy + needleLength * sin(angle),
);

// Calculate two base points perpendicular to needle angle
final perpendicularAngle = angle + pi / 2;

final basePoint1 = Offset(
  center.dx + (baseWidth / 2) * cos(perpendicularAngle),
  center.dy + (baseWidth / 2) * sin(perpendicularAngle),
);

final basePoint2 = Offset(
  center.dx - (baseWidth / 2) * cos(perpendicularAngle),
  center.dy - (baseWidth / 2) * sin(perpendicularAngle),
);

// Draw triangle path
final path = Path()
  ..moveTo(tip.dx, tip.dy)       // Tip (sharp top)
  ..lineTo(basePoint1.dx, basePoint1.dy) // Bottom right
  ..lineTo(basePoint2.dx, basePoint2.dy) // Bottom left
  ..close();

canvas.drawPath(path, pointerPaint);

// Optional: draw a small circle at center for needle pivot
canvas.drawCircle(center, 6, Paint()..color = Colors.white);



  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
