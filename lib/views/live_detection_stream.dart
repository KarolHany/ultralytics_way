import 'package:flutter/material.dart';
import 'package:ultralytics_yolo/ultralytics_yolo.dart';

class LiveDetectionScreen extends StatefulWidget {
  const LiveDetectionScreen({super.key});

  @override
  State<LiveDetectionScreen> createState() => _LiveDetectionScreenState();
}

class _LiveDetectionScreenState extends State<LiveDetectionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('YOLOv11 Live Detection')),
      body: YOLOView(
        modelPath: 'assets/ai_models/detectionModel/yolo11s_float16.tflite',
        task: YOLOTask.detect,
        onResult: (results) {
          if (results.isNotEmpty) {
            print('تم الكشف عن ${results.length} أجسام');
            for (var res in results) {
              print(
                '→ ${res.className} | ثقة: ${(res.confidence * 100).toStringAsFixed(1)}%',
              );
            }
          }
        },
        useGpu: true,
        confidenceThreshold: 0.35,
        iouThreshold: 0.45,
        showOverlays: true,   // اختياري – يرسم الصناديق تلقائيًا
        lensFacing: LensFacing.back,
      ),
    );
  }
}
