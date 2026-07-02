import 'dart:typed_data';
import 'package:comic_price/screens/scan_result_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:camera/camera.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../bloc/scan/scan_bloc.dart';
import '../bloc/scan/scan_event.dart';
import '../bloc/scan/scan_state.dart';
import 'analysis_loading_screen.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  CameraController? _cameraController;
  bool _isCameraInitialized = false;
  bool _isFlashOn = false;
  Uint8List? _capturedImageBytes;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;

      _cameraController = CameraController(
        cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _cameraController!.initialize();
      if (!mounted) return;

      setState(() {
        _isCameraInitialized = true;
      });
    } catch (e) {
      debugPrint("Camera initialization error: $e");
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;
    final scanBloc = context.read<ScanBloc>();

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    return Scaffold(
      backgroundColor: isLight ? const Color(0xFFF8F9FA) : Colors.black,
      body: BlocConsumer<ScanBloc, ScanState>(
        listener: (context, state) {
          if (state.isLoading) {
            bool isAlreadyLoading = false;
            Navigator.popUntil(context, (route) {
              if (route.settings.name == '/loading') {
                isAlreadyLoading = true;
              }
              return true;
            });

            if (!isAlreadyLoading && _capturedImageBytes != null) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  settings: const RouteSettings(name: '/loading'),
                  builder: (context) => AnalysisLoadingScreen(imageBytes: _capturedImageBytes!),
                ),
              );
            }
          }

          if (state.isSuccess && state.scannedComics.isNotEmpty) {
            Navigator.popUntil(context, (route) => route.isFirst || route.settings.name != '/loading');
            Navigator.pop(context);

            final latestComic = state.scannedComics.last;

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ScanResultScreen(
                  comicData: latestComic,
                  imageBytes: latestComic['imageBytes'],
                ),
              ),
            );
          }

          if (state.errorMessage != null) {
            Navigator.popUntil(context, (route) => route.isFirst || route.settings.name != '/loading');

            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (dialogContext) => AlertDialog(
                backgroundColor: isLight ? Colors.white : const Color(0xFF1A1A1A),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                title: Text(
                    "Scan Failed",
                    style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold)
                ),
                content: Text(
                  state.errorMessage!.contains("503")
                      ? "Gemini servers are busy right now. Please try scanning again."
                      : state.errorMessage!,
                  style: TextStyle(color: isLight ? Colors.black54 : Colors.grey),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      scanBloc.add(ResetScanStateEvent());
                      setState(() {
                        _capturedImageBytes = null;
                      });
                    },
                    child: Text(
                        "Try Again",
                        style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)
                    ),
                  )
                ],
              ),
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              Container(
                width: double.infinity,
                height: double.infinity,
                color: isLight ? const Color(0xFFF8F9FA) : Colors.black,
                child: state.isLoading
                    ? Center(child: CircularProgressIndicator(color: theme.colorScheme.primary))
                    : (_isCameraInitialized && _cameraController != null)
                    ? SizedOverflowBox(
                  alignment: Alignment.center,
                  size: Size(screenWidth, screenHeight),
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: screenWidth,
                      height: screenWidth * _cameraController!.value.aspectRatio,
                      child: CameraPreview(_cameraController!),
                    ),
                  ),
                )
                    : Center(child: CircularProgressIndicator(color: theme.colorScheme.primary)),
              ),

              Positioned(
                top: mediaQuery.padding.top + 12,
                left: screenWidth * 0.045,
                child: CircleAvatar(
                  backgroundColor: isLight ? Colors.white.withOpacity(0.7) : Colors.black.withOpacity(0.4),
                  radius: screenWidth * 0.05,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: Icon(
                        Icons.close,
                        color: isLight ? Colors.black87 : Colors.white,
                        size: screenWidth * 0.055
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),

              if (!state.isLoading)
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.05,
                          vertical: screenHeight * 0.012,
                        ),
                        decoration: BoxDecoration(
                          color: isLight ? theme.colorScheme.primary : Colors.white,
                          borderRadius: BorderRadius.circular(screenWidth * 0.03),
                        ),
                        child: Text(
                          "SCAN COMIC FRONT COVER",
                          style: TextStyle(
                            color: isLight ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.032,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      CustomPaint(
                        size: Size(screenWidth * 0.04, screenHeight * 0.008),
                        painter: TrianglePainter(color: isLight ? theme.colorScheme.primary : Colors.white),
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      Container(
                        width: screenWidth * 0.72,
                        height: screenHeight * 0.42,
                        decoration: const BoxDecoration(color: Colors.transparent),
                        child: Stack(
                          children: [
                            _buildCorner(top: 0, left: 0, isTop: true, isLeft: true, screenWidth: screenWidth, color: isLight ? theme.colorScheme.primary : Colors.white),
                            _buildCorner(top: 0, right: 0, isTop: true, isLeft: false, screenWidth: screenWidth, color: isLight ? theme.colorScheme.primary : Colors.white),
                            _buildCorner(bottom: 0, left: 0, isTop: false, isLeft: true, screenWidth: screenWidth, color: isLight ? theme.colorScheme.primary : Colors.white),
                            _buildCorner(bottom: 0, right: 0, isTop: false, isLeft: false, screenWidth: screenWidth, color: isLight ? theme.colorScheme.primary : Colors.white),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              Positioned(
                bottom: mediaQuery.padding.bottom + screenHeight * 0.04,
                left: 0,
                right: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildRoundButton(
                        icon: _isFlashOn ? Icons.flash_on : Icons.flash_off,
                        screenWidth: screenWidth,
                        isLight: isLight,
                        onTap: () async {
                          if (_isCameraInitialized && _cameraController != null) {
                            setState(() {
                              _isFlashOn = !_isFlashOn;
                            });
                            await _cameraController!.setFlashMode(
                              _isFlashOn ? FlashMode.torch : FlashMode.off,
                            );
                          }
                        },
                      ),

                      GestureDetector(
                        onTap: (state.isLoading || !_isCameraInitialized)
                            ? null
                            : () async {
                          try {
                            final XFile file = await _cameraController!.takePicture();

                            final croppedFile = await ImageCropper().cropImage(
                              sourcePath: file.path,
                              uiSettings: [
                                AndroidUiSettings(
                                  toolbarTitle: 'Crop Comic Cover',
                                  toolbarColor: isLight ? const Color(0xFFF8F9FA) : const Color(0xFF141414),
                                  toolbarWidgetColor: isLight ? Colors.black : Colors.white,
                                  initAspectRatio: CropAspectRatioPreset.original,
                                  lockAspectRatio: false,
                                  backgroundColor: isLight ? Colors.white : Colors.black,
                                  activeControlsWidgetColor: theme.colorScheme.primary,
                                ),
                              ],
                            );

                            if (croppedFile != null) {
                              final Uint8List bytes = await croppedFile.readAsBytes();

                              setState(() {
                                _capturedImageBytes = bytes;
                              });

                              scanBloc.add(StartComicScan(bytes));
                            }
                          } catch (e) {
                            debugPrint("Capture/Crop Error: $e");
                          }
                        },
                        child: Container(
                          width: screenWidth * 0.2,
                          height: screenWidth * 0.2,
                          decoration: BoxDecoration(
                            color: state.isLoading
                                ? Colors.grey
                                : (isLight ? theme.colorScheme.primary : Colors.white),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 10,
                                spreadRadius: 1,
                              )
                            ],
                          ),
                          padding: EdgeInsets.all(screenWidth * 0.015),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: isLight ? Colors.white : Colors.black,
                                  width: 2
                              ),
                            ),
                          ),
                        ),
                      ),

                      _buildRoundButton(
                        icon: Icons.image_outlined,
                        screenWidth: screenWidth,
                        isLight: isLight,
                        onTap: () async {
                          final ImagePicker picker = ImagePicker();

                          final XFile? image = await picker.pickImage(
                            source: ImageSource.gallery,
                            imageQuality: 85,
                          );

                          if (image != null) {
                            final Uint8List pickedBytes = await image.readAsBytes();

                            setState(() {
                              _capturedImageBytes = pickedBytes;
                            });

                            if (context.mounted) {
                              context.read<ScanBloc>().add(StartComicScan(pickedBytes));
                            }
                          }
                        },
                      )
                    ],
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }

  Widget _buildCorner({double? top, double? bottom, double? left, double? right, required bool isTop, required bool isLeft, required double screenWidth, required Color color}) {
    final thickness = screenWidth * 0.012;
    final length = screenWidth * 0.08;
    return Positioned(
      top: top, bottom: bottom, left: left, right: right,
      child: SizedBox(
        width: length,
        height: length,
        child: Stack(
          children: [
            Positioned(top: isTop ? 0 : null, bottom: isTop ? null : 0, left: 0, right: 0, child: Container(height: thickness, color: color)),
            Positioned(top: 0, bottom: 0, left: isLeft ? 0 : null, right: isLeft ? null : 0, child: Container(width: thickness, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildRoundButton({required IconData icon, required double screenWidth, required bool isLight, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: screenWidth * 0.065,
        backgroundColor: isLight ? Colors.white.withOpacity(0.85) : Colors.black38,
        child: Icon(
            icon,
            color: isLight ? Colors.black87 : Colors.white,
            size: screenWidth * 0.06
        ),
      ),
    );
  }
}

class TrianglePainter extends CustomPainter {
  final Color color;
  TrianglePainter({this.color = Colors.white});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..style = PaintingStyle.fill;
    final path = Path()..moveTo(0, 0)..lineTo(size.width, 0)..lineTo(size.width / 2, size.height)..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}