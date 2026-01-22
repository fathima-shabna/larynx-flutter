import 'dart:io';
import 'package:dio/dio.dart' show FormData, MultipartFile, Response;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:larynxapp/api/loginapi.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LarynxDetectionPage extends StatefulWidget {
  const LarynxDetectionPage({super.key});

  @override
  State<LarynxDetectionPage> createState() => _LarynxDetectionPageState();
}

class _LarynxDetectionPageState extends State<LarynxDetectionPage>
    with SingleTickerProviderStateMixin {
  File? _selectedImage;
  String? _detectionResult;
  String? _description;

  final ImagePicker _picker = ImagePicker();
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
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
        _detectionResult = null;
        _description = null;
      });
    }
  }

 void _analyzeImage() async {
  if (_selectedImage == null) return;

  setState(() {
    _detectionResult = "Analyzing image... 🔍";
  });

  try {
    // Dio dio = Dio();

    // Replace with your API endpoint
    SharedPreferences prefs = await SharedPreferences.getInstance();
      int? loginid= prefs.getInt('lid');
    String apiUrl = "$baseurl/DiseaseDetectionView/$loginid";

    // Prepare form data with the image
    FormData formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(
        _selectedImage!.path,
        filename: _selectedImage!.path, //.split('/').last
      ),
    });

    // Send POST request
    Response response = await dio.post(
      apiUrl,
      data: formData,
      
    );
    print(response.data);

    // Assuming API returns: { "result": "Larynx seems Healthy ✅" }
    if (response.statusCode == 200 && response.data != null) {
      setState(() {
        _detectionResult = response.data["full_form"] ?? "Analysis complete ✅";
        _description = response.data["description"] ?? "";
      });
    } else {
      setState(() {
        _detectionResult = "Unexpected response from server ⚠️";
      });
    }
  } catch (e) {
    setState(() {
      _detectionResult = "Error analyzing image ❌\n$e";
    });
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Larynx Detection",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Colors.grey[900]!,
      Colors.white12.withOpacity(0.4), // softer white
      Colors.white10.withOpacity(0.3), // even softer white
      Colors.grey[850]!,
    ],
    stops: [
      0.0 + _animationController.value * 0.4,
      0.3 + _animationController.value * 0.4,
      0.6 + _animationController.value * 0.4,
      1.0
    ],
  ),
  borderRadius: BorderRadius.circular(20),
  boxShadow: [
    BoxShadow(
      color: Colors.deepPurpleAccent.withOpacity(0.3), // softer glow
      blurRadius: 15,
      spreadRadius: 1.5,
    ),
  ],
),

              child: child,
            );
          },
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _selectedImage == null
                    ? Column(
                        children: const [
                          Icon(Icons.image_outlined,
                              size: 100, color: Colors.white70),
                          SizedBox(height: 16),
                          Text(
                            "Upload a Larynx Image",
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white),
                          ),
                        ],
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.file(
                          _selectedImage!,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                const SizedBox(height: 20),
            
                // Camera & Gallery buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => _pickImage(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt, color: Colors.white),
                      label: const Text("Camera"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => _pickImage(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library, color: Colors.white),
                      label: const Text("Gallery"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
            
                const SizedBox(height: 20),
            
                // Analyze button
                ElevatedButton(
                  onPressed: _analyzeImage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "Analyze",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
            
                const SizedBox(height: 20),
            
                // Detection Result
                if (_detectionResult != null)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _detectionResult!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.green,
                          ),
                        ),
                        Text(
                          _description ?? "",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color.fromARGB(179, 51, 49, 49),
                            fontWeight: FontWeight.w400,
                            fontStyle: FontStyle.italic,
                            shadows: [
                              Shadow(
                                color: Colors.black45,
                                offset: Offset(0, 1),
                                blurRadius: 2,
                              ),
                            ],
                          ),
                          maxLines: 30,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
