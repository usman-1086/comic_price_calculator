import 'dart:typed_data';
import 'package:equatable/equatable.dart';

abstract class ScanEvent extends Equatable {
  const ScanEvent();
  @override
  List<Object?> get props => [];
}

class ResetScanStateEvent extends ScanEvent {}

class StartComicScan extends ScanEvent {
  final Uint8List imageBytes;
  const StartComicScan(this.imageBytes);

  @override
  List<Object?> get props => [imageBytes];
}