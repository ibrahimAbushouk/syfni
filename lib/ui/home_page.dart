import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:syfni/services/notification_services.dart';
import 'package:get/get.dart';
import 'package:syfni/ui/theme.dart';
import 'package:syfni/widgets/add_tack_bar.dart';
import '../services/theme_services.dart';
import '../widgets/my_button.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var notifyHelper;
  late ThemeService _themeService;
  DateTime _selectedDate = DateTime.now();
  @override
  void initState() {
    super.initState();
    _themeService = Get.find<ThemeService>();

    notifyHelper = NotifiHelper();
    notifyHelper.initializeNotification();
    notifyHelper.requestIOSPermission();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeService>(
      builder: (controller) {
        return Scaffold(
          appBar: _appBar(controller),
          body: SingleChildScrollView(
            child: Column(
              children: [_addTaskBar(controller), _addDateBar()],
            ),
          ),
        );
      },
    );
  }

  _addDateBar() {
    return Container(
      margin: const EdgeInsets.only(top: 20, left: 20),
      child: DatePicker(
        DateTime.now(),
        height: 110,
        width: 80,
        initialSelectedDate: DateTime.now(),
        selectionColor: primaryClr,
        selectedTextColor: Colors.white,
        dayTextStyle: GoogleFonts.lato(
          textStyle: TextStyle(
              fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey),
        ),
        monthTextStyle: GoogleFonts.lato(
          textStyle: TextStyle(
              fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey),
        ),
        onDateChange: (date) {
          _selectedDate = date;
        },
      ),
    );
  }

  _addTaskBar(ThemeService controller) {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat.yMMMMd().format(DateTime.now()),
                  style: subHeadingStyle(controller.isDarkMode),
                ),
                Text(
                  "Today",
                  style: headingStyle(controller.isDarkMode),
                ),
              ],
            ),
          ),
          MyButton(
            label: "+ Add Task",
            onTap: () => Get.to(() => const AddTackBar()),
          ),
        ],
      ),
    );
  }

  AppBar _appBar(ThemeService controller) {
    return AppBar(
      elevation: 0,
      backgroundColor: controller.isDarkMode ? darkHeaderClr : white,
      leading: GestureDetector(
        onTap: () {
          controller.switchTheme();
          notifyHelper.displayNotification(
              title: "Theme Changed",
              body: controller.isDarkMode
                  ? "Activated Dark Theme"
                  : "Activated Light Theme");
        },
        child: Icon(
          controller.isDarkMode
              ? Icons.wb_sunny_outlined
              : Icons.nightlight_round,
          size: 20,
          color: controller.isDarkMode ? Colors.white : Colors.black,
        ),
      ),
      actions: const [
        CircleAvatar(
          backgroundImage: AssetImage("assets/images/profile_image.png"),
        ),
        SizedBox(width: 20),
      ],
    );
  }
}
