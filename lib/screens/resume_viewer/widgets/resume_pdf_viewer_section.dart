import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

import '../../../theme/app_colors.dart';
import '../data/resume_viewer_models.dart';

/// Embedded PDF viewer with zoom, navigation, thumbnails, and fit controls.
class ResumePdfViewerSection extends StatefulWidget {
  const ResumePdfViewerSection({
    super.key,
    required this.controller,
    required this.pageCount,
    required this.onFullscreen,
    this.fitMode = ResumePdfFitMode.page,
    this.onFitModeChanged,
  });

  final PdfControllerPinch controller;
  final int pageCount;
  final VoidCallback onFullscreen;
  final ResumePdfFitMode fitMode;
  final ValueChanged<ResumePdfFitMode>? onFitModeChanged;

  @override
  State<ResumePdfViewerSection> createState() => _ResumePdfViewerSectionState();
}

class _ResumePdfViewerSectionState extends State<ResumePdfViewerSection> {
  final _pageFieldController = TextEditingController();

  @override
  void dispose() {
    _pageFieldController.dispose();
    super.dispose();
  }

  Future<void> _zoomBy(double factor) async {
    final matrix = Matrix4.copy(widget.controller.value);
    matrix.scale(factor, factor, 1);
    await widget.controller.goTo(
      destination: matrix,
      duration: const Duration(milliseconds: 180),
    );
    if (mounted) setState(() {});
  }

  Future<void> _fitPage() async {
    final destination = widget.controller.calculatePageFitMatrix(
      pageNumber: widget.controller.page,
    );
    if (destination != null) {
      await widget.controller.goTo(destination: destination);
      widget.onFitModeChanged?.call(ResumePdfFitMode.page);
      if (mounted) setState(() {});
    }
  }

  Future<void> _fitWidth() async {
    final destination = widget.controller.calculatePageFitMatrix(
      pageNumber: widget.controller.page,
      padding: 0,
    );
    if (destination != null) {
      await widget.controller.goTo(destination: destination);
      widget.onFitModeChanged?.call(ResumePdfFitMode.width);
      if (mounted) setState(() {});
    }
  }

  Future<void> _jumpToPage(int page) async {
    final target = page.clamp(1, widget.pageCount);
    await widget.controller.animateToPage(
      pageNumber: target,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 20,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            _toolbar(context),
            const Divider(height: 1, color: AppColors.borderLight),
            SizedBox(
              height: 420,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(18),
                ),
                child: PdfViewPinch(
                  controller: widget.controller,
                  scrollDirection: Axis.vertical,
                  builders: PdfViewPinchBuilders<DefaultBuilderOptions>(
                    options: const DefaultBuilderOptions(),
                    documentLoaderBuilder: (_) => const Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    ),
                    pageLoaderBuilder: (_) => const Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    ),
                    errorBuilder: (_, error) => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          'Unable to load PDF preview.\n$error',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            _thumbnails(),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _toolbar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Wrap(
        spacing: 4,
        runSpacing: 4,
        alignment: WrapAlignment.center,
        children: [
          IconButton(
            tooltip: 'Zoom Out',
            onPressed: () => _zoomBy(0.85),
            icon: const Icon(Icons.zoom_out_rounded, size: 20),
          ),
          IconButton(
            tooltip: 'Zoom In',
            onPressed: () => _zoomBy(1.15),
            icon: const Icon(Icons.zoom_in_rounded, size: 20),
          ),
          IconButton(
            tooltip: 'Previous Page',
            onPressed: () async {
              await widget.controller.previousPage(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
              );
              if (mounted) setState(() {});
            },
            icon: const Icon(Icons.chevron_left_rounded),
          ),
          ValueListenableBuilder(
            valueListenable: widget.controller.pageListenable,
            builder: (context, page, _) {
              return Text(
                'Page $page / ${widget.pageCount}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              );
            },
          ),
          IconButton(
            tooltip: 'Next Page',
            onPressed: () async {
              await widget.controller.nextPage(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
              );
              if (mounted) setState(() {});
            },
            icon: const Icon(Icons.chevron_right_rounded),
          ),
          SizedBox(
            width: 52,
            height: 36,
            child: TextField(
              controller: _pageFieldController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: '#',
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onSubmitted: (v) {
                final page = int.tryParse(v);
                if (page != null) _jumpToPage(page);
              },
            ),
          ),
          TextButton(
            onPressed: _fitWidth,
            child: const Text('Fit Width', style: TextStyle(fontSize: 11)),
          ),
          TextButton(
            onPressed: _fitPage,
            child: const Text('Fit Page', style: TextStyle(fontSize: 11)),
          ),
          IconButton(
            tooltip: 'Fullscreen',
            onPressed: widget.onFullscreen,
            icon: const Icon(Icons.fullscreen_rounded, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _thumbnails() {
    return SizedBox(
      height: 56,
      child: ValueListenableBuilder(
        valueListenable: widget.controller.pageListenable,
        builder: (context, currentPage, _) {
          return ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: widget.pageCount,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final page = index + 1;
              final selected = page == currentPage;
              return GestureDetector(
                onTap: () => _jumpToPage(page),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 44,
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.primary.withValues(alpha: 0.14)
                        : AppColors.backgroundLight,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: selected ? AppColors.primary : AppColors.borderLight,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.picture_as_pdf_outlined,
                        size: 16,
                        color: selected ? AppColors.primary : AppColors.textGrey,
                      ),
                      Text(
                        '$page',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: selected ? AppColors.primary : AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// Fullscreen PDF overlay.
class ResumePdfFullscreen extends StatefulWidget {
  const ResumePdfFullscreen({
    super.key,
    required this.controller,
    required this.pageCount,
  });

  final PdfControllerPinch controller;
  final int pageCount;

  @override
  State<ResumePdfFullscreen> createState() => _ResumePdfFullscreenState();
}

class _ResumePdfFullscreenState extends State<ResumePdfFullscreen> {
  Future<void> _zoomBy(double factor) async {
    final matrix = Matrix4.copy(widget.controller.value);
    matrix.scale(factor, factor, 1);
    await widget.controller.goTo(
      destination: matrix,
      duration: const Duration(milliseconds: 180),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.onPrimary,
        title: const Text('Resume — Full Screen'),
        actions: [
          IconButton(
            onPressed: () => _zoomBy(0.85),
            icon: const Icon(Icons.zoom_out_rounded),
          ),
          IconButton(
            onPressed: () => _zoomBy(1.15),
            icon: const Icon(Icons.zoom_in_rounded),
          ),
        ],
      ),
      body: PdfViewPinch(
        controller: widget.controller,
        scrollDirection: Axis.vertical,
      ),
    );
  }
}
