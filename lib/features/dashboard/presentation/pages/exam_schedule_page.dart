import 'package:flutter/material.dart';

class ExamSchedulePage extends StatefulWidget {
  const ExamSchedulePage({Key? key}) : super(key: key);

  @override
  _ExamSchedulePageState createState() => _ExamSchedulePageState();
}

class _ExamSchedulePageState extends State<ExamSchedulePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Exam And Test Schedule",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // White TabBar
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              indicatorColor: Colors.blue.shade900,
              labelColor: Colors.blue.shade900,
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(fontWeight: FontWeight.w600),
              tabs: const [
                Tab(text: "Exam"),
                Tab(text: "Class Test"),
              ],
            ),
          ),

          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildExamTab(), _buildClassTestTab()],
            ),
          ),
        ],
      ),
    );
  }

  // ========== Exam Tab ==========
  Widget _buildExamTab() {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        _examCard("Final Term Examination", "Incomplete", false),
        _examCard("Mid Term Examination", "Complete", true),
        _examCard("Mid Term Examination", "Complete", true),
      ],
    );
  }

  Widget _examCard(String title, String status, bool isComplete) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.blue.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Text(
                  "Start Date: ",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                const Text("01/01/2024"),
              ],
            ),
            Row(
              children: [
                const Text(
                  "End Date: ",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                const Text("10/01/2024"),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Status: $status",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isComplete ? Colors.green : Colors.red,
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade800,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    "View Pdf",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ========== Class Test Tab ==========
  Widget _buildClassTestTab() {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        _classTestCard(
          "Science And Technology",
          "29/12/2003",
          "1 PM - 3 PM",
          "Chapter 1 and 2",
        ),
        _classTestCard(
          "Mathematics",
          "30/12/2003",
          "10 AM - 12 PM",
          "Chapter 3 and 4",
        ),
      ],
    );
  }

  Widget _classTestCard(
    String subject,
    String date,
    String time,
    String syllabus,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.blue.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRow("Subject", subject),
            _buildRow("Date", date),
            _buildRow("Time", time),
            _buildRow("Syllabus", syllabus),
            const SizedBox(height: 8),
            const Text(
              "Note : Solve All the Questions",
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$title : ",
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
