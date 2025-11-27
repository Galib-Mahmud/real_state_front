import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:realstate/core/consts/app_colors.dart';
import 'package:realstate/core/consts/image_consts.dart';
import 'package:realstate/core/styles/text_styles.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:fl_chart/fl_chart.dart';

class PropertyDetailsScreen extends StatelessWidget {
  const PropertyDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Flat / apartment for sale',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(20.r),
            child: Image.asset(
              ImageConst.onboardingBg,
              height: 300.h,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // Title and Price
          const SizedBox(height: 16),

          Text(
            'Plaza España, 12',
            style: Theme.of(
              context,
            ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            '€692,000',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Row(
            children: const [
              Icon(Icons.location_on_outlined, size: 18, color: Colors.grey),
              SizedBox(width: 4),
              Text('3284 Skyview Lane. WA 98001'),
            ],
          ),
          const SizedBox(height: 12),

          // Property info (bedrooms, area, floors)
          Row(
            children: const [
              Icon(Icons.bed_outlined, size: 18),
              SizedBox(width: 4),
              Text('3 Bedroom'),
              SizedBox(width: 16),
              Icon(Icons.square_foot_outlined, size: 18),
              SizedBox(width: 4),
              Text('60.5 m²'),
              SizedBox(width: 16),
              Icon(Icons.layers_outlined, size: 18),
              SizedBox(width: 4),
              Text('2 Floor'),
            ],
          ),

          const SizedBox(height: 24),
          const Divider(),

          // Listing Description
          const Text(
            'Listing Description',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
          ),
          const SizedBox(height: 12),
          ToggleButtons(
            isSelected: const [true, false],
            borderRadius: BorderRadius.circular(12),
            selectedColor: Colors.white,
            color: Colors.black87,
            fillColor: Colors.black87,
            children: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text('English'),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text('France'),
              ),
            ],
            onPressed: (_) {},
          ),
          const SizedBox(height: 12),
          const Text(
            "The architectural firm has done an exceptional job, preserving the building's historical essence, its traditional Cádiz façade and patio, enhanced by a classic design that combines with the vanguard design and materials of the interior...",
            style: TextStyle(color: Colors.black87, height: 1.5),
          ),

          const SizedBox(height: 24),
          const Divider(),

          // Facility section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Facility',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
              ),
              Text(
                'View all',
                style: TextStyle(color: Colors.blueAccent, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 20,
            runSpacing: 10,
            children: const [
              Text('• Wifi'),
              Text('• Sauna'),
              Text('• Smart TV'),
              Text('• First Aid Kit'),
              Text('• BBQ Grill'),
            ],
          ),

          const SizedBox(height: 24),
          const Divider(),

          // Energy Rating
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Energy Rating',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
              ),
              Text(
                'View certificate',
                style: TextStyle(color: Colors.blueAccent, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Consumption: A+'),
          const Text('Emission: A+'),
          const SizedBox(height: 12),
          EnergyRatingGauge(consumptionValue: 82.5, emissionValue: 76.3),

          const SizedBox(height: 24),
          const Divider(),

          // Trends & Indicators
          const Text(
            'Trends & Indicates',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
          ),
          const SizedBox(height: 8),
          const Text(
            'for other studio apartments in Jumeirah Village Circle (JVC)',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 12),
          Container(
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[200],
            ),
            child: PriceTrendChart(
              spots: [
                FlSpot(0, 62.7),
                FlSpot(1, 62.5),
                FlSpot(2, 63.0),
                FlSpot(3, 63.5),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const Divider(),

          // Average Rent
          const Text(
            'Average Annual Rent/saft',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
          ),
          const SizedBox(height: 8),
          const Text(
            'for other studio apartments in Jumeirah Village Circle (JVC)',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 16),
          const Text('Asking price*'),
          const Text(
            '*These trends are calculated using a proprietary algorithm based on prices advertised on us.',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 50),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsetsGeometry.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
              ),
              onPressed: () {
                showMessageAgentDialog(context);
              },
              child: Text("Contact", style: AppTextStyles.buttonTextStyle()),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              onPressed: () {
                showRequestTourDialog(context);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Request a tour",
                    style: AppTextStyles.w4s14().copyWith(color: Colors.white),
                  ),
                  Text(
                    "as early as today at 11:00 am",
                    style: AppTextStyles.w4s14().copyWith(fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Request a tour dialog
  Future<void> showRequestTourDialog(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Request a tour',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Choose your preferred date and time. The agent will confirm availability shortly',
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 16),

                // Date & Time
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: 'Select a date',
                          prefixIcon: const Icon(Icons.calendar_today_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: 'Preferred time',
                          prefixIcon: const Icon(Icons.access_time),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Contact Info
                CheckboxListTile(
                  activeColor: Colors.yellow,
                  value: true,
                  onChanged: (_) {},
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Use your contact information'),
                ),
                ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: const Text('John Walker'),
                  subtitle: const Text('john@example.com'),
                ),

                // Notes
                const SizedBox(height: 8),
                TextField(
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Additional notes (optional)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Submit button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Request a tour',
                    style: AppTextStyles.buttonTextStyle().copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }


  // Message agent dialog
  Future<void> showMessageAgentDialog(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Wrap(
            spacing: 10,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Message agent',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Property info card
              Card(
                elevation: 0,
                color: Colors.grey[100],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      ImageConst.onboardingBg, // your image
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: const Text('€692,000'),
                  subtitle: const Text('3284 Skyview Lane. WA 98001'),
                  trailing: const Icon(Icons.apartment_outlined),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  hintText:
                      'Hey there! This place looks beautiful! Is it still available?',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Phone',
                  prefixText: '+1 ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Your name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              CheckboxListTile(
                activeColor: Colors.yellow,
                value: true,
                onChanged: (_) {},
                contentPadding: EdgeInsets.zero,
                title: const Text('Save to your favorites'),
              ),
              const SizedBox(height: 8),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'Contact via chat',
                  style: AppTextStyles.buttonTextStyle().copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}

class EnergyRatingGauge extends StatelessWidget {
  final double consumptionValue; // e.g. 80 (for “A+” scale)
  final double emissionValue;

  const EnergyRatingGauge({
    super.key,
    required this.consumptionValue,
    required this.emissionValue,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: SfRadialGauge(
        axes: <RadialAxis>[
          RadialAxis(
            minimum: 0,
            maximum: 100,
            ranges: <GaugeRange>[
              GaugeRange(startValue: 0, endValue: 20, color: Colors.red),
              GaugeRange(startValue: 20, endValue: 40, color: Colors.orange),
              GaugeRange(startValue: 40, endValue: 60, color: Colors.yellow),
              GaugeRange(
                startValue: 60,
                endValue: 80,
                color: Colors.lightGreen,
              ),
              GaugeRange(startValue: 80, endValue: 100, color: Colors.green),
            ],
            pointers: <GaugePointer>[
              NeedlePointer(value: consumptionValue),
              // you could overlay another pointer or gauge for emission if desired
            ],
            annotations: <GaugeAnnotation>[
              GaugeAnnotation(
                widget: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Consumption: ${consumptionValue.toStringAsFixed(0)}'),
                    Text('Emission: ${emissionValue.toStringAsFixed(0)}'),
                  ],
                ),
                angle: 90,
                positionFactor: 0.7,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PriceTrendChart extends StatelessWidget {
  final List<FlSpot> spots;

  const PriceTrendChart({super.key, required this.spots});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          borderData: FlBorderData(
            border: const Border(
              bottom: BorderSide(color: Colors.grey),
              left: BorderSide(color: Colors.grey),
            ),
          ),
          gridData: FlGridData(show: true, horizontalInterval: 1),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  switch (value.toInt()) {
                    case 0:
                      return const Text('Jul');
                    case 1:
                      return const Text('Sep');
                    case 2:
                      return const Text('Nov');
                    case 3:
                      return const Text('Jan');
                    default:
                      return const Text('');
                  }
                },
              ),
            ),
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              barWidth: 2,
              color: Colors.blue,
              dotData: FlDotData(show: true),
            ),
          ],
        ),
      ),
    );
  }
}
