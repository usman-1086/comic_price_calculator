import 'package:equatable/equatable.dart';

class ScanState extends Equatable {
  final List<Map<String, dynamic>> scannedComics; // Global list to store all comics
  final bool isLoading;
  final bool isSuccess;
  final String? errorMessage;

  const ScanState({
    this.scannedComics = const [],
    this.isLoading = false,
    this.isSuccess = false,
    this.errorMessage,
  });

  ScanState copyWith({
    List<Map<String, dynamic>>? scannedComics,
    bool? isLoading,
    bool? isSuccess,
    String? errorMessage,
  }) {
    return ScanState(
      scannedComics: scannedComics ?? this.scannedComics,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [scannedComics, isLoading, isSuccess, errorMessage];
}