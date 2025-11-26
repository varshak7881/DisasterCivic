import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:path_provider/path_provider.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    initializeCamera();
    requestLocationPermission();
  }

  // Ask for location permission
  Future<void> requestLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
    }

    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      await Geolocator.requestPermission();
    }
  }

  // Camera initialization
  Future<void> initializeCamera() async {
    final cameras = await availableCameras();
    final cam = cameras.first;

    _controller = CameraController(
      cam,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await _controller!.initialize();

    setState(() {
      _isInitialized = true;
    });
  }

  // Capture photo + location
  Future<void> _capturePhoto() async {
    if (!_controller!.value.isInitialized) return;

    final picture = await _controller!.takePicture();

    final directory = await getApplicationDocumentsDirectory();
    final filePath =
        "${directory.path}/${DateTime.now().millisecondsSinceEpoch}.jpg";

    final File savedImage = await File(picture.path).copy(filePath);

    // 🔥 Get latitude + longitude
    Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    // 🔥 Return BOTH image & geo-data to previous page
    Navigator.pop(context, {
      "imagePath": savedImage.path,
      "latitude": pos.latitude,
      "longitude": pos.longitude,
      "timestamp": DateTime.now().toString(),
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Capture Photo"),
        backgroundColor: Colors.black,
      ),
      body: Stack(
        children: [
          CameraPreview(_controller!),

          // Capture Button
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: FloatingActionButton(
                backgroundColor: Colors.white,
                onPressed: _capturePhoto,
                child: const Icon(Icons.camera_alt, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
