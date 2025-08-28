import 'package:flutter/material.dart';

class FeesDetailsPage extends StatelessWidget {
  const FeesDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // ---------------- APPBAR ----------------
          Container(
            color: Colors.blue[900],
            padding: const EdgeInsets.only(top: 40, left: 10, right: 10, bottom: 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                const Spacer(),
                const Text(
                  "Fees Details",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ---------------- MAIN CARD ----------------
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildRow("Academic Year", "2024 - 2025"),
                    const SizedBox(height: 12),
                    _buildRow("Total Fees", "₹ 17000"),
                    const SizedBox(height: 12),
                    _buildRow("Paid Fees", "₹ 17000"),
                    const SizedBox(height: 12),
                    _buildRow("Pending Fees", "₹ 17000"),
                    const SizedBox(height: 20),
                    
                    // ----------- Download Receipt ------------
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Download Fees Receipt",
                          style: TextStyle(fontSize: 13),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            // Add your download logic here
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            elevation: 2,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: const BorderSide(color: Colors.grey),
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("Download Pdf",
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12)),
                              Icon(Icons.arrow_forward_ios,
                                  size: 12, color: Colors.black),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- Reusable Row Widget ----------------
  Widget _buildRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "$title : ",
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}
