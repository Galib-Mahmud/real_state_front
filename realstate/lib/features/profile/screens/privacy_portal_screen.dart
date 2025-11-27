import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:realstate/core/styles/text_styles.dart';

class PrivacyPortalScreen extends StatefulWidget {
  const PrivacyPortalScreen({super.key});

  @override
  State<PrivacyPortalScreen> createState() => _PrivacyPortalScreenState();
}

class _PrivacyPortalScreenState extends State<PrivacyPortalScreen> {
  bool _dataVisibility = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text("Privacy portal", style: AppTextStyles.buttonTextStyle()),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: SingleChildScrollView(
          child: Column(
            spacing: 10.h,
            children: [
              ListTileItem(title: "Manage data shared with landlords"),
              ListTileItem(title: "Download my data"),
              ListTileItem(title: "Opt-out of data processing"),
              ListTileItem(
                title: "Block property suggestions by certain criteria",
              ),
              ListTileItem(title: "Clear browsing history"),
              ListTile(
                title: Text("Data Visibility"),
                trailing: Switch(
                  value: _dataVisibility,
                  onChanged: (value) => setState(() {
                    _dataVisibility = value;
                  }),
                  trackOutlineColor: WidgetStatePropertyAll(Colors.transparent),
                  activeThumbColor: Colors.white,
                  inactiveThumbColor: Colors.white,
                  activeTrackColor: Colors.grey.withOpacity(0.3),
                  inactiveTrackColor: Colors.grey.withOpacity(0.3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ListTileItem extends StatelessWidget {
  final String title;

  const ListTileItem({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title, style: AppTextStyles.w5s14()),
      trailing: Icon(Icons.arrow_forward_ios),
    );
  }
}
