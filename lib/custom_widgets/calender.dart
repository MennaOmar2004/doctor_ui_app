import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class Calender extends StatefulWidget {
  const Calender({super.key});

  @override
  State<Calender> createState() => _CalenderState();
}

class _CalenderState extends State<Calender> {
  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              DateFormat('MMMM').format(focusedDay),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w400),
            ),

            Expanded(
              child: Center(
                child: Text(
                  DateFormat('yyyy').format(focusedDay),
                  style: const TextStyle(
                    fontSize: 22,
                    color: Color(0xff5A88C6),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 25),

        TableCalendar(
          firstDay: DateTime.utc(2010, 10, 16),
          lastDay: DateTime.utc(2030, 3, 14),
          focusedDay: focusedDay,
          headerVisible: false,
          startingDayOfWeek: StartingDayOfWeek.monday,

          selectedDayPredicate: (day) {
            return isSameDay(selectedDay, day);
          },

          onDaySelected: (select, focused) {
            setState(() {
              selectedDay = select;
              focusedDay = focused;
            });
          },

          daysOfWeekStyle: DaysOfWeekStyle(
            weekdayStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),

            weekendStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),

            dowTextFormatter: (date, locale) {
              return DateFormat('EEEEE', locale).format(date);
            },
          ),

          daysOfWeekHeight: 33,

          calendarStyle: CalendarStyle(
            defaultTextStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),

            outsideTextStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Colors.grey,
            ),

            weekendTextStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),

            todayDecoration: BoxDecoration(
              color: Color(0xff5A88C6),
              shape: BoxShape.circle,
            ),

            selectedDecoration: BoxDecoration(
              color: Color(0xff5A88C6),
              shape: BoxShape.circle,
            ),
          ),
        ),
        
      ],
    );
  }
}
