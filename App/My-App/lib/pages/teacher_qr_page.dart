import 'package:flutter/material.dart';
import 'pages/teacher_qr_page.dart';

class TeacherQrPage extends StatefulWidget {
  const TeacherQrPage({super.key});

  @override
  State<TeacherQrPage> createState() => _TeacherQrPageState();
}

class _TeacherQrPageState extends State<TeacherQrPage> {
  // ตัวอย่างข้อมูลคลาส
  final List<ClassItem> classes = const [
    ClassItem(code: '11256043', name: 'DATA MINING'),
    ClassItem(code: '11256016', name: 'DATABASE SYSTEMS'),
  ];

  int selectedIndex = 0;

  // สร้าง payload ของ QR (ปรับรูปแบบได้ตามที่ต้องการ)
  String _buildQrPayload(ClassItem c) {
    // ตัวอย่าง: ใส่ชนิดเป็น "attendance", รหัสวิชา และ timestamp
    final ts = DateTime.now().toIso8601String();
    return '{"type":"attendance","courseCode":"${c.code}","courseName":"${c.name}","ts":"$ts"}';
  }

  @override
  Widget build(BuildContext context) {
    final selectedClass = classes[selectedIndex];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('คลาสเรียน'),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 700;

          final listPanel = _ClassList(
            items: classes,
            selectedIndex: selectedIndex,
            onTap: (i) => setState(() => selectedIndex = i),
          );

          final qrPanel = _QrPreview(
            title: selectedClass.name,
            subtitle: selectedClass.code,
            payload: _buildQrPayload(selectedClass),
          );

          return Padding(
            padding: const EdgeInsets.all(16),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 380, child: listPanel),
                      const SizedBox(width: 24),
                      Expanded(child: qrPanel),
                    ],
                  )
                : Column(
                    children: [listPanel, const SizedBox(height: 16), qrPanel],
                  ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton.large(
        onPressed: () {
          // ตรงนี้เอาไว้ “สร้างเซสชัน/QR ใหม่” ได้
          setState(() {}); // refresh ให้ payload มี timestamp ใหม่
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomAppBar(
        height: 68,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              tooltip: 'หน้าหลัก',
              icon: const Icon(Icons.home_outlined),
              onPressed: () {},
            ),
            const SizedBox(width: 48), // เว้นที่ให้ FAB
            IconButton(
              tooltip: 'ออกจากระบบ',
              icon: const Icon(Icons.logout_outlined),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _ClassList extends StatelessWidget {
  const _ClassList({
    required this.items,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<ClassItem> items;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          _ClassCard(
            item: items[i],
            selected: i == selectedIndex,
            onTap: () => onTap(i),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _ClassCard extends StatelessWidget {
  const _ClassCard({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final ClassItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = selected
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.outlineVariant;

    return Material(
      color: Colors.white,
      elevation: selected ? 2 : 1,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(color: borderColor, width: selected ? 2 : 1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: selected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.code,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QrPreview extends StatelessWidget {
  const _QrPreview({
    required this.title,
    required this.subtitle,
    required this.payload,
  });

  final String title;
  final String subtitle;
  final String payload;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          QrImageView(
            data: payload,
            size: 260,
            version: QrVersions.auto,
            gapless: true,
            eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square),
            dataModuleStyle: const QrDataModuleStyle(
              dataModuleShape: QrDataModuleShape.square,
            ),
          ),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          Text(
            subtitle,
            style: TextStyle(color: Theme.of(context).colorScheme.outline),
          ),
          const SizedBox(height: 8),
          Text(
            'Payload:\n$payload',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.outline,
            ),
          ),
        ],
      ),
    );
  }
}

class ClassItem {
  final String code;
  final String name;
  const ClassItem({required this.code, required this.name});
}
