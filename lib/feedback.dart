import 'package:flutter/material.dart';
import 'package:larynxapp/api/feedbackApi.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController feedbackController = TextEditingController();
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 6))
          ..repeat(reverse: true);
  }

  @override
  void dispose() {
    feedbackController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void sendFeedbacks() async{
    if (feedbackController.text.isNotEmpty) {
      await sendFeedback(feedbackController.text, context);
      feedbackController.clear();
      
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Feedback"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: AnimatedBuilder(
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
                "Send Feedback",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: feedbackController,
                maxLines: 5,
                style: const TextStyle(color: Colors.white),
                decoration: buildInputDecoration("Write your feedback..."),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: sendFeedbacks,
                style: buttonStyle(),
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reuse styles from complaints page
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
