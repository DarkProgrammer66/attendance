import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class EmployeeCalendarScreen extends StatefulWidget {
  final String employeeName;
  const EmployeeCalendarScreen({Key? key, required this.employeeName})
    : super(key: key);

  @override
  State<EmployeeCalendarScreen> createState() => _EmployeeCalendarScreenState();
}

class _EmployeeCalendarScreenState extends State<EmployeeCalendarScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // Simulasi riwayat absensi bulanan karyawan tersebut
  // Key: tanggal (hari), Value: status kehadiran
  final Map<int, String> _historyAttendance = {
    1: 'Present',
    2: 'Present',
    3: 'Late',
    6: 'Present',
    7: 'Present',
    8: 'Absent',
    9: 'Leave',
    10: 'Present',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Riwayat: ${widget.employeeName}'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Widget Kalender Utama
            TableCalendar(
              firstDay: DateTime.utc(2025, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              calendarFormat: _calendarFormat,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              onFormatChanged: (format) {
                setState(() {
                  _calendarFormat = format;
                });
              },

              // Kustomisasi Tampilan Sel Kalender Berdasarkan Status Absensi
              calendarBuilders: CalendarBuilders(
                defaultBuilder: (context, day, focusedDay) {
                  // Cek apakah tanggal ini ada di riwayat simulasi kita
                  if (_historyAttendance.containsKey(day.day) &&
                      day.month == DateTime.now().month) {
                    String status = _historyAttendance[day.day]!;
                    Color bgColor = Colors.transparent;

                    if (status == 'Present') bgColor = Colors.green.shade400;
                    if (status == 'Late') bgColor = Colors.orange.shade400;
                    if (status == 'Absent') bgColor = Colors.red.shade400;
                    if (status == 'Leave') bgColor = Colors.blue.shade400;

                    return Container(
                      margin: const EdgeInsets.all(4.0),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: bgColor,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${day.day}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }
                  return null; // Tampilan standar bawaan package jika tidak ada riwayat
                },
              ),
            ),

            const Divider(height: 30, thickness: 1),

            // Komponen Legenda Warna (Petunjuk Status)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Keterangan Warna:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  _buildLegendItem(Colors.green, "Present (Hadir Tepat Waktu)"),
                  _buildLegendItem(Colors.orange, "Late (Terlambat Datang)"),
                  _buildLegendItem(Colors.red, "Absent (Alpa / Tidak Hadir)"),
                  _buildLegendItem(Colors.blue, "Leave (Izin / Cuti Resmi)"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Helper untuk membuat baris legenda
  Widget _buildLegendItem(Color color, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
