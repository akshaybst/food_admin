import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class StatisticsSection extends StatefulWidget {
  const StatisticsSection({Key? key}) : super(key: key);

  @override
  State<StatisticsSection> createState() => _StatisticsSectionState();
}

class _StatisticsSectionState extends State<StatisticsSection> {
  bool _ascending = true;
  String _sortColumn = "sales";
  String _filterCategory = "All";
  TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Dashboard Overview",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          _buildDashboardCards(),
          SizedBox(height: 30),
          _buildChartsRow(),
        ],
      ),
    );
  }
  Widget _buildDashboardCards(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCard("Total Revenue", "\$25,000", Icons.attach_money, Colors.greenAccent),
        _buildCard("Avg Order Value", "\$100", Icons.attach_money, Colors.blueAccent),
        _buildCard("Total Customers", "\$1500", Icons.people, Colors.purpleAccent),
        _buildCard("Total Products", "\$500", Icons.inventory, Colors.orangeAccent),
      ],
    );
  }

  _buildCard(String title, String value, IconData icon, Color color){
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(15),
        ),
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  size: 30,
                  color: color,
                ),
                SizedBox(width: 10,),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black.withOpacity(0.9),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _buildChartsRow(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(width: 350, child: _buildLineChart("Sales Trend"),),
        SizedBox(width: 350, child: _buildLineChart("New Trend"),),
        SizedBox(width: 350, child: _buildLineChart("My Trend"),),
      ],
    );
  }



  _buildLineChart(String name){
    return _buildLineChartContainer(
      title: name,
      chart: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta)=> 
                    Text(
                      [
                        "Jan",
                        "Feb",
                        "Mar",
                        "Apr",
                        "May"
                      ][value.toInt()],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    )
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                getTitlesWidget: (value, meta) => Text(
                  "${value.toInt()}K",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                )
              )
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: [
                FlSpot(0, 1),
                FlSpot(1, 1.5),
                FlSpot(2, 2),
                FlSpot(3, 2.5),
                FlSpot(4, 3),
              ],
              isCurved: true,
              color: Colors.blue,
              barWidth: 3,
              isStrokeCapRound: true,
              belowBarData: BarAreaData(
                show: true,
                color: Colors.blue.withOpacity(0.1),
              )
            ),
          ],
          lineTouchData: LineTouchData(
            handleBuiltInTouches: true,
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (List<LineBarSpot> touchedBarSpots){
                return touchedBarSpots.map((barSpot){
                  final flSpot = barSpot;
                  return LineTooltipItem('${flSpot.y}', TextStyle(color: Colors.white));
                }).toList();
              }
            )
          )
        ),
      )
    );
  }

  _buildLineChartContainer({required String title, required Widget chart}) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 3)
          ),
        ],
      ),
      child: Column(
        children: [
          Text(title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),),
          SizedBox(height: 16),
          SizedBox(height: 200, child: chart),
        ],
      ),
    );
  }
}
