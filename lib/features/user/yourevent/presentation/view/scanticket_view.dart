import 'dart:async' show StreamSubscription, unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/user/yourevent/presentation/cubit/scanticket_cubit.dart';
import 'package:tribe/features/user/yourevent/presentation/widget/scanneroverlay_painter.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/utils/logger.dart';

class ScanticketView extends StatefulWidget {
  const ScanticketView({super.key});

  @override
  State<ScanticketView> createState() => _ScanticketViewState();
}

class _ScanticketViewState extends State<ScanticketView> with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  late MobileScannerController _scannerController;
  StreamSubscription<BarcodeCapture>? _subscription;
  late bool _isFlashOn;
  late ScannerState? _scannerState;
  Uint8List? _capturedImage;
  late AnimationController _animationController;
  late Animation<double> _scanAnimation;
  late bool _isInitialized;

  @override
  void initState() {
    super.initState();
    _scannerState = ScannerState.initial;
    _isFlashOn = false;
    _isInitialized = false;
    _scannerController = MobileScannerController(
      detectionTimeoutMs: 1000,
      formats: [BarcodeFormat.qrCode],
      autoZoom: true,
      torchEnabled: _isFlashOn,
      cameraResolution: const Size(1280, 720),
      returnImage: true,
    );

    _animationController = AnimationController(vsync: this, duration: const Duration(seconds: 3));

    _scanAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));

    _animationController.repeat(reverse: true);

    WidgetsBinding.instance.addObserver(this);
    _initializeScanner();
  }

  Future<void> _initializeScanner() async {
    try {
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
        _subscription = _scannerController.barcodes.listen(_handleBarcode);
      }
    } catch (e) {
      logger.e('Failed to initialize scanner: $e');
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    }
  }

  void _handleBarcode(BarcodeCapture capture) {
    if (_scannerState == ScannerState.scanned) return;

    if (capture.barcodes.isNotEmpty) {
      final barcode = capture.barcodes.first;
      final rawValue = barcode.rawValue;

      if (rawValue != null && barcode.format == BarcodeFormat.qrCode) {
        final image = capture.image;
        setState(() {
          _scannerState = ScannerState.scanned;
          if (image != null) {
            _capturedImage = image;
          }
        });
        _animationController.stop();
        HapticFeedback.mediumImpact();
        _processScannedCode(rawValue);
      }
    }
  }

  void _processScannedCode(String code) {
    logger.i('Processing code: $code');
    final uri = Uri.parse(code);
    if (uri.host == 'wetribe.io' && uri.pathSegments[0] == 'app' && uri.pathSegments[1] == 'ticket') {
      final ticketCode = uri.pathSegments[2];
      logger.i('Valid ticket id : $ticketCode');
      context.read<ScanticketCubit>().scanTicket(id: ticketCode);
    }
  }

  void _resetScanner() {
    setState(() {
      _scannerState = ScannerState.initial;
      _capturedImage = null;
    });
    _subscription = _scannerController.barcodes.listen(_handleBarcode);
    _animationController.reset();
    _animationController.repeat(reverse: true);
    logger.i('Scanner reset and ready to scan again');
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        return;
      case AppLifecycleState.resumed:
        _subscription = _scannerController.barcodes.listen(_handleBarcode);
      case AppLifecycleState.inactive:
        unawaited(_subscription?.cancel());
        _subscription = null;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _subscription?.cancel();
    _scannerController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ScanticketCubit, ScanticketState>(
      listener: (context, state) {
        state.maybeWhen(
          orElse: () {},
          success: (ticket) {
            if (ticket.userTicket?.status == 'scanned') {
              _scannerState = ScannerState.scanned;
              HapticFeedback.mediumImpact();
            } else if (ticket.userTicket?.status == 'not_scanned') {
              _scannerState = ScannerState.notScanned;
              HapticFeedback.mediumImpact();
            } else if (ticket.userTicket?.status == 'expired') {
              _scannerState = ScannerState.expired;
              HapticFeedback.mediumImpact();
            } else if (ticket.userTicket?.status == 'cancelled') {
              _scannerState = ScannerState.cancelled;
              HapticFeedback.mediumImpact();
            }
            setState(() {});
          },
          failure: (message) {
            _scannerState = ScannerState.error;
            setState(() {});
            UiHelpers.showToast(context, 'error', message);
          },
        );
      },
      child: CustomScaffold(
        extendBodyBehindAppBar: true,
        appBar: const CustomAppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            'Scan Tickets',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
          ),
        ),
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(image: Assets.images.scanbg.provider(), fit: BoxFit.cover),
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            color: _scannerState == ScannerState.scanned
                ? AppColor.scanbgSuccess
                : _scannerState == ScannerState.notScanned
                ? AppColor.scanbgError
                : _scannerState == ScannerState.expired
                ? AppColor.scanbgError
                : _scannerState == ScannerState.cancelled
                ? AppColor.scanbgError
                : _scannerState == ScannerState.error
                ? AppColor.scanbgError
                : _scannerState == ScannerState.initial
                ? AppColor.scanbgInitial
                : Colors.transparent,
            child: SafeArea(
              child: Column(
                children: [
                  const Spacer(),
                  Center(
                    child: Column(
                      children: [
                        Container(
                          height: 250,
                          width: 250,
                          padding: const EdgeInsets.all(2),
                          child: ClipRRect(borderRadius: BorderRadius.circular(40), child: _buildScannerContent()),
                        ),
                        AppSizes.h(20),
                        BlocBuilder<ScanticketCubit, ScanticketState>(
                          builder: (context, state) {
                            return state.maybeWhen(
                              loading: () => Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    'Verifying Ticket',
                                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                                  ),
                                  AppSizes.w(8),
                                  const SpinKitWave(color: Colors.white, size: 14),
                                ],
                              ),
                              orElse: () => Column(
                                children: [
                                  Text(
                                    _getScannerText(),
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      color: AppColor.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  if (_scannerState == ScannerState.scanned || _scannerState == ScannerState.error) ...[
                                    AppSizes.h(16),
                                    ElevatedButton(
                                      onPressed: _resetScanner,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        foregroundColor: Colors.black,
                                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                      ),
                                      child: const Text('Scan Another Code'),
                                    ),
                                  ],
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  SafeArea(
                    top: false,
                    child: GestureDetector(
                      onTap: () {
                        if (_scannerState == ScannerState.initial && _isInitialized) {
                          setState(() {
                            _isFlashOn = !_isFlashOn;
                            _scannerController.toggleTorch();
                          });
                          if (_isFlashOn) {
                            HapticFeedback.lightImpact();
                          }
                        }
                      },
                      child: Container(
                        height: 60,
                        width: 60,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: AppColor.black.withValues(alpha: 0.5), shape: BoxShape.circle),
                        child: Assets.icons.flashlight.svg(
                          width: 30,
                          height: 30,
                          colorFilter: ColorFilter.mode(
                            _isFlashOn ? AppColor.white : AppColor.gray5,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScannerContent() {
    if (!_isInitialized) {
      return Container(
        decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(40)),
        child: const Center(
          child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.white), strokeWidth: 3),
        ),
      );
    }

    if (_scannerState == ScannerState.scanned && _capturedImage != null ||
        _scannerState == ScannerState.notScanned ||
        _scannerState == ScannerState.expired ||
        _scannerState == ScannerState.cancelled ||
        _scannerState == ScannerState.error) {
      return Stack(
        alignment: Alignment.center,
        children: [
          Image.memory(_capturedImage!, height: 250, width: 250, fit: BoxFit.cover),
          CustomPaint(size: const Size(250, 250), painter: ScannerOverlayPainter(animationValue: 0.5)),
          Container(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(40),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                child: const Icon(Icons.check, color: Colors.white, size: 40),
              ),
              const SizedBox(height: 12),
              const Text(
                'QR Code Scanned',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        ],
      );
    }

    return MobileScanner(
      controller: _scannerController,
      overlayBuilder: (context, constraints) {
        return Stack(
          children: [
            Container(decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.5))),
            AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return CustomPaint(
                  size: constraints.biggest,
                  painter: ScannerOverlayPainter(animationValue: _scanAnimation.value),
                );
              },
            ),
          ],
        );
      },
    );
  }

  String _getScannerText() {
    if (!_isInitialized) {
      return 'Initializing scanner...';
    }
    if (_scannerState == ScannerState.scanned) {
      return 'Success!';
    } else if (_scannerState == ScannerState.notScanned) {
      return 'Ticket Not Valid';
    } else if (_scannerState == ScannerState.expired) {
      return 'Ticket Expired';
    } else if (_scannerState == ScannerState.cancelled) {
      return 'Ticket Cancelled';
    } else if (_scannerState == ScannerState.error) {
      return 'You are not allowed to scan this ticket';
    }
    return 'Scan your ticket QR code';
  }
}
