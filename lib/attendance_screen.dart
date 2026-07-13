import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'employee_calendar_screen.dart'; // Kita akan buat ini di langkah 3

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({Key? key}) : super(key: key);

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  // Simulasi data karyawan dan status kehadirannya hari ini
  final List<Map<String, dynamic>> _employees = [
    {
      'id': 'EMP001',
      'name': 'Alex Wijaya',
      'role': 'Mobile Developer',
      'status': 'Present',
    },
    {
      'id': 'EMP002',
      'name': 'Budi Santoso',
      'role': 'UI/UX Designer',
      'status': 'Late',
    },
    {
      'id': 'EMP003',
      'name': 'Siti Aminah',
      'role': 'HR Manager',
      'status': 'Absent',
    },
    {
      'id': 'EMP004',
      'name': 'Rian Hidayat',
      'role': 'Backend Engineer',
      'status': 'Leave',
    },
  ];

  // Fungsi pembantu untuk menentukan warna badge status
  Color _getStatusColor(String status) {
    switch (status) {
      case 'Present':
        return Colors.green;
      case 'Late':
        return Colors.orange;
      case 'Absent':
        return Colors.red;
      case 'Leave':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    String todayStr = DateFormat('EEEE, dd MMMM yyyy').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Manajemen Kehadiran',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Info Tanggal
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            color: Colors.indigo.withOpacity(0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Presensi Hari Ini:',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  todayStr,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
              ],
            ),
          ),

          // Daftar Karyawan
          Expanded(
            child: ListView.builder(
              itemCount: _employees.length,
              itemBuilder: (context, index) {
                final emp = _employees[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  elevation: 2,
                  child: ListTile(
                    onTap: () {
                      // Pindah ke halaman kalender detail karyawan saat di-klik
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              EmployeeCalendarScreen(employeeName: emp['name']),
                        ),
                      );
                    },
                    leading: CircleAvatar(
                      backgroundColor: Colors.indigo,
                      child: Text(
                        emp['name'][0],
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      emp['name'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(emp['role']),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: emp['status'],
                          icon: Icon(
                            Icons.arrow_drop_down,
                            color: _getStatusColor(emp['status']),
                          ),
                          style: TextStyle(
                            color: _getStatusColor(emp['status']),
                            fontWeight: FontWeight.bold,
                          ),
                          items: <String>['Present', 'Late', 'Absent', 'Leave']
                              .map<DropdownMenuItem<String>>((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              })
                              .toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              emp['status'] = newValue!;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
