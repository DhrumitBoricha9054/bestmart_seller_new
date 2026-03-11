import 'package:active_ecommerce_seller_app/data_model/chart_response.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/shop_repository.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class SimpleBarChart extends StatefulWidget {
  final bool? animate;

  SimpleBarChart({this.animate});

  @override
  State<SimpleBarChart> createState() => _SimpleBarChartState();
}

class _SimpleBarChartState extends State<SimpleBarChart> {
  List<ChartResponse> chartList = [];

  List<BarChartGroupData> _createSampleData() {
    return List.generate(chartList.length, (index) {
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: chartList[index].total?.toDouble() ?? 0.0,
            color: MyTheme.app_accent_color,
            width: 12,
          ),
        ],
      );
    });
  }

  getChart() async {
    var response = await ShopRepository().chartRequest();
    chartList.addAll(response);
    setState(() {});
  }

  @override
  void initState() {
    getChart();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return chartList.isEmpty
        ? Container()
        : BarChart(
      BarChartData(
        barGroups: _createSampleData(),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) => Text(
                value.toString(),
                style: TextStyle(
                  fontSize: 10,
                  color: MyTheme.grey_153,
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return Text(
                  chartList[value.toInt()].date ?? '',
                  style: TextStyle(
                    fontSize: 10,
                    color: MyTheme.grey_153,
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(
          show: false,
        ),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              return BarTooltipItem(
                rod.toY.toString(),
                TextStyle(
                  color: Colors.blueGrey,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}







// import 'package:active_ecommerce_seller_app/data_model/chart_response.dart';
// import 'package:active_ecommerce_seller_app/my_theme.dart';
// import 'package:active_ecommerce_seller_app/repositories/shop_repository.dart';
// import 'package:flutter/material.dart';
// import 'package:charts_flutter/flutter.dart' as charts;
// import 'package:charts_flutter/flutter.dart';
//
// class SimpleBarChart extends StatefulWidget {
//   final bool? animate;
//
//   SimpleBarChart({this.animate});
//
//   @override
//   State<SimpleBarChart> createState() => _SimpleBarChartState();
//
//   /// Create one series with sample hard coded data.
// }
//
// class _SimpleBarChartState extends State<SimpleBarChart> {
//   List<ChartResponse> chartList = [];
//
//   List<charts.Series<OrdinalSales, String>> _createSampleData() {
//     final data = List.generate(chartList.length, (index) {
//       return OrdinalSales(
//           chartList[index].date ?? '', (chartList[index].total?.toInt() ?? 0));
//       // return OrdinalSales("Sep-"+(10+ index).toString(), (chartList[0].total.toInt()-index));
//     });
//
//     return [
//       Series<OrdinalSales, String>(
//         colorFn: (__, _) =>
//             charts.ColorUtil.fromDartColor(MyTheme.app_accent_color),
//         id: 'Sales',
//         domainFn: (OrdinalSales sales, _) => sales.year,
//         measureFn: (OrdinalSales sales, _) => sales.sales,
//         data: data,
//       )
//     ];
//   }
//
//   getChart() async {
//     var response = await ShopRepository().chartRequest();
//     chartList.addAll(response);
//     setState(() {});
//   }
//
//   @override
//   void initState() {
//     getChart();
//     // TODO: implement initState
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return chartList.isEmpty
//         ? Container()
//         : BarChart(
//             _createSampleData(),
//             domainAxis: OrdinalAxisSpec(
//               renderSpec: SmallTickRendererSpec(
//                 labelStyle: TextStyleSpec(
//                   fontSize: 10, // size in Pts.
//                   color: charts.ColorUtil.fromDartColor(MyTheme.grey_153),
//                 ),
//               ),
//             ),
//             defaultRenderer: charts.BarRendererConfig(
//               maxBarWidthPx: 12,
//               fillPattern: charts.FillPatternType.solid,
//             ),
//             animate: widget.animate,
//             primaryMeasureAxis: charts.NumericAxisSpec(
//               renderSpec: charts.GridlineRendererSpec(
//                 labelJustification: charts.TickLabelJustification.outside,
//                 minimumPaddingBetweenLabelsPx: 1,
//                 //axisLineStyle:charts.LineStyleSpec() ,
//                 // Tick and Label styling here.
//                 labelStyle: charts.TextStyleSpec(
//                     fontSize: 10, // size in Pts.
//                     color: charts.MaterialPalette.gray.shadeDefault),
//               ),
//             ),
//           );
//   }
// }
//
// /// Sample ordinal data type.
// class OrdinalSales {
//   final String year;
//   final int sales;
//
//   OrdinalSales(this.year, this.sales);
// }
