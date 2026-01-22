import 'package:flutter/material.dart';
import 'package:larynxapp/api/complaintApi.dart';

class ComplaintsPage extends StatefulWidget {
  const ComplaintsPage({super.key});

  @override
  State<ComplaintsPage> createState() => _ComplaintsPageState();
}

class _ComplaintsPageState extends State<ComplaintsPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController complaintController = TextEditingController();
  List<Map<String, dynamic>> complaints = [];

  late AnimationController _animationController;

  Future<List<Map<String, dynamic>>> viewAllComplaints() async{
    final data = await viewComplaints();
    setState(() {
      complaints = data;
    });
    return complaints;
  }

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 6))
          ..repeat(reverse: true);

    viewAllComplaints();
  }

  @override
  void dispose() {
    complaintController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void sendComplaints() async{
    if (complaintController.text.isNotEmpty) {
      
        await sendComplaint(complaintController.text, context);
    
      complaintController.clear();
      viewAllComplaints();
      
    }
  }

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Complaints"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Animated card for submitting complaint
              AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: buildCardDecoration(),
                    child: child,
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Send Complaint",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: complaintController,
                      maxLines: 3,
                      style: const TextStyle(color: Colors.white),
                      decoration: buildInputDecoration("Enter your complaint"),
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: sendComplaints,
                      style: buttonStyle(),
                      child: const Text("Submit"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // List of complaints + replies
              const Text(
                "Past Complaints",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              ListView.builder(
                itemCount: complaints.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final c = complaints[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.grey[850]?.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Complaint: ${c["complaint"]}",
                            style: const TextStyle(color: Colors.white)),
                        const SizedBox(height: 8),
                        Text("Reply: ${c["reply"] ?? "No reply yet"}",
                            style: const TextStyle(
                                color: Colors.greenAccent, fontSize: 14)),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable styling
  BoxDecoration buildCardDecoration() {
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.grey[900]!,
          Colors.white38.withOpacity(0.6),
          Colors.white30.withOpacity(0.6),
          Colors.grey[850]!,
        ],
        stops: [0.0, 0.3, 0.6, 1.0],
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.deepPurpleAccent.withOpacity(0.4),
          blurRadius: 20,
          spreadRadius: 2,
        ),
      ],
    );
  }

  InputDecoration buildInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white54),
      filled: true,
      fillColor: Colors.grey[800]?.withOpacity(0.6),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
    );
  }

  ButtonStyle buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    );
  }
}
