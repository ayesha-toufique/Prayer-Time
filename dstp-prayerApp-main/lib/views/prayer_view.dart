import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import '../models/prayer_model.dart';
import 'widgets/prayer_card.dart';

class PrayerView extends StatefulWidget {
  const PrayerView({super.key});

  @override
  State<PrayerView> createState() => _PrayerViewState();
}

class _PrayerViewState extends State<PrayerView> {
  Day? prayerCurrentTime;
  String country = 'Pakistan';
  String city = 'Karachi';
  Prayer? prayerData;

  Future<Prayer?> prayerTime([String country = 'Pakistan', String city = 'Karachi']) async {
    Uri url = Uri.parse('https://prayertime.info/api/${country.toLowerCase()}/${city.toLowerCase()}.json');
    var response = await http.get(url);
    if (response.statusCode == 200 || response.statusCode == 201) {
      final prayer = prayerFromJson(response.body);
      return prayer;
    }
    return null;
  }

  @override
  void initState() {
    onInitCalled();
    // TODO: implement initState
    super.initState();
  }

  Future<void> onInitCalled() async {
    prayerData = await prayerTime();
    if (prayerData != null) {
      city = prayerData!.city!;
      country = prayerData!.country!;
      prayerCurrentTime = prayerData?.days?[0];
    }
    print("FAJR ===> ${prayerCurrentTime != null ? prayerCurrentTime!.dhuhr : "--"}");
  }

  @override
  Widget build(BuildContext context) {
    print(city);
    print(country);
    final size = MediaQuery.of(context).size;
    final s = size.width / 320;

    return Scaffold(
      
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent),
      backgroundColor: const Color(0xFF0A1F28),
      body: 
      
      SingleChildScrollView(
        child: Container(
          
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/images/prayer_time_app_bg.png'), fit: BoxFit.cover, alignment: Alignment.center),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16 * s),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAppBar(s),
                  SizedBox(height: 9 * s),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$city, $country',
                        style: TextStyle(color: Colors.white, fontSize: 20 * s, fontWeight: FontWeight.w500, height: 1.2),
                      ),
                      SizedBox(height: 17 * s),
                      Text(
                        prayerCurrentTime != null ? DateFormat('EE ,dd-MMMM-yyyy').format(prayerCurrentTime!.date!) : '--/--',
                        // "${prayerCurrentTime?.date ?? '--/--'}",
                        style: TextStyle(color: Colors.white, fontSize: 18 * s, fontWeight: FontWeight.w400, height: 1.2),
                      ),
                    ],
                  ),
                  SizedBox(height: 75 * s),
                  PrayerCard(name: "Fajr", time: prayerCurrentTime != null ? prayerCurrentTime!.fajr! : "--", s: s),
                  SizedBox(height: 8 * s),
                  PrayerCard(name: "Dhur", time: prayerCurrentTime != null ? prayerCurrentTime!.dhuhr! : "--", s: s),
                  SizedBox(height: 8 * s),
                  PrayerCard(name: "Asr", time: prayerCurrentTime != null ? prayerCurrentTime!.asr! : "--", s: s),
                  SizedBox(height: 8 * s),
                  PrayerCard(name: "Maghrib", time: prayerCurrentTime != null ? prayerCurrentTime!.maghrib! : "--", s: s),
                  SizedBox(height: 8 * s),
                  PrayerCard(name: "Isha'a", time: prayerCurrentTime != null ? prayerCurrentTime!.isha! : "--", s: s),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(double s) {
    return SizedBox(
      height: 56 * s,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            'Prayer Time',
            style: TextStyle(color: Colors.white, fontSize: 20 * s, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
