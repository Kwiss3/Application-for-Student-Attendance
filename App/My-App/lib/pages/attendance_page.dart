import 'package:flutter/material.dart';

class AttendancePage extends StatelessWidget {
  final String subject;

  AttendancePage({required this.subject});

  // ข้อมูลการเข้าเรียนตามวิชา
  final Map<String, List<Map<String, String>>> attendanceData = {
    'DATA MINING': [
      {'name': 'กวิสรา แซ่เชี่ยว', 'time': '10:00 น.'},
      {'name': 'สมชาย วงศ์', 'time': '10:15 น.'},
    ],
    'DATABASE SYSTEMS': [
      {'name': 'พิมพ์ชนก เจริญ', 'time': '09:30 น.'},
      {'name': 'อรนุช ทองสุข', 'time': '11:00 น.'},
    ],
  };

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> students = attendanceData[subject] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text('ประวัติการเข้าเรียน')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'ปฏิทินการเข้าเรียน',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Table(
              border: TableBorder.all(),
              children: [
                TableRow(
                  children:
                      [
                            'อาทิตย์',
                            'จันทร์',
                            'อังคาร',
                            'พุธ',
                            'พฤหัสบดี',
                            'ศุกร์',
                            'เสาร์',
                          ]
                          .map(
                            (day) => TableCell(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Center(child: Text(day)),
                              ),
                            ),
                          )
                          .toList(),
                ),
                // เพิ่มแถวปฏิทินที่เหลือตามต้องการ
              ],
            ),
            SizedBox(height: 20),
            Text(
              'รายชื่อคนที่เข้าเรียนในวิชา $subject:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(students[index]['name'] ?? ''),
                    subtitle: Text('เวลา: ${students[index]['time'] ?? ''}'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
