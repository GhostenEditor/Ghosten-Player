import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;
import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../previews/previews.dart';
import '../../../../utils/cache_manager.dart';

class DetailBackground extends StatefulWidget {
  const DetailBackground({
    super.key,
    required this.backgroundColor,
    this.offsetY = 0,
    required this.imageUrl,
    required this.height,
  });

  final Color backgroundColor;
  final double offsetY;
  final String imageUrl;
  final double height;

  @override
  State<DetailBackground> createState() => _DetailBackgroundState();
}

class _DetailBackgroundState extends State<DetailBackground> {
  FragmentShader? _shader;
  FragmentShader? _gaussianHShader;
  FragmentShader? _gaussianVShader;
  ui.Image? _image;
  late double _offsetY = min(widget.offsetY * 0.6, widget.height);

  @override
  void initState() {
    super.initState();
    _loadResources();
  }

  @override
  void dispose() {
    _shader?.dispose();
    _gaussianHShader?.dispose();
    _gaussianVShader?.dispose();
    _image?.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant DetailBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.offsetY != oldWidget.offsetY) {
      final double offset = min(widget.offsetY * 0.6, widget.height);
      if (_offsetY != offset) {
        _offsetY = offset;
        setState(() {});
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_shader == null || _image == null) {
      return ColoredBox(color: widget.backgroundColor);
    }

    return RepaintBoundary(
      child: CustomPaint(
        painter: _ShaderPainter(
          image: _image!,
          shader: _shader!,
          gaussianHShader: _gaussianHShader!,
          gaussianVShader: _gaussianVShader!,
          backgroundColor: widget.backgroundColor,
          offsetY: _offsetY,
          sigma: Curves.easeInQuad.transform(_offsetY / widget.height) * 30,
        ),
        size: Size.fromHeight(widget.height),
      ),
    );
  }

  Future<void> _loadResources() async {
    final FragmentProgram program = await FragmentProgram.fromAsset('shaders/translate_shadow.frag');
    final FragmentShader shader = program.fragmentShader();
    final FragmentProgram gaussianProgram = await FragmentProgram.fromAsset('shaders/gaussian_blur.frag');
    final FragmentShader gaussianHShader = gaussianProgram.fragmentShader();
    final FragmentShader gaussianVShader = gaussianProgram.fragmentShader();

    final File file = await dioCacheManager.getSingleFile(widget.imageUrl);
    final Codec codec = await instantiateImageCodec(await file.readAsBytes());
    final FrameInfo frame = await codec.getNextFrame();

    if (!mounted) {
      return;
    }
    setState(() {
      _shader = shader;
      _gaussianHShader = gaussianHShader;
      _gaussianVShader = gaussianVShader;
      _image = frame.image;
    });
  }
}

class _ShaderPainter extends CustomPainter {
  _ShaderPainter({
    required this.image,
    required this.backgroundColor,
    required this.shader,
    required this.gaussianHShader,
    required this.gaussianVShader,
    this.offsetY = 0,
    this.sigma = 0,
  });

  final ui.Image image;
  final FragmentShader shader;
  final FragmentShader gaussianHShader;
  final FragmentShader gaussianVShader;
  final Color backgroundColor;
  final double offsetY;
  final double sigma;
  final bool useBlur = true;

  @override
  void paint(Canvas canvas, Size size) {
    ui.Image imageSource = image;

    if (sigma > 0.01) {
      final recorder = ui.PictureRecorder();
      final pass1Canvas = Canvas(recorder);
      _paintGaussianBlurPass(gaussianHShader, pass1Canvas, size, imageSource, .horizontal);

      imageSource = recorder.endRecording().toImageSync(size.width.round(), size.height.round());

      final recorder2 = ui.PictureRecorder();
      final pass2Canvas = Canvas(recorder2);

      _paintGaussianBlurPass(gaussianVShader, pass2Canvas, size, imageSource, .vertical);
      imageSource.dispose();

      imageSource = recorder2.endRecording().toImageSync(size.width.round(), size.height.round());
    }

    _paintTranslateShadowPass(shader, canvas, size, imageSource);

    if (imageSource != image) {
      imageSource.dispose();
    }
  }

  @override
  bool shouldRepaint(covariant _ShaderPainter oldDelegate) {
    return oldDelegate.image != image || oldDelegate.shader != shader || oldDelegate.offsetY != offsetY;
  }

  void _paintGaussianBlurPass(FragmentShader shader, Canvas canvas, Size size, ui.Image image, Axis direction) {
    shader.setImageSampler(0, image, filterQuality: .medium);
    shader.setFloat(0, size.width);
    shader.setFloat(1, size.height);
    shader.setFloat(2, image.width.toDouble());
    shader.setFloat(3, image.height.toDouble());
    shader.setFloat(4, direction == Axis.horizontal ? 1.0 : 0.0);
    shader.setFloat(5, direction == Axis.horizontal ? 0.0 : 1.0);
    shader.setFloat(6, sigma);

    final pass1Paint = Paint()..shader = shader;
    canvas.drawRect(Offset.zero & size, pass1Paint);
  }

  void _paintTranslateShadowPass(FragmentShader shader, Canvas canvas, Size size, ui.Image image) {
    shader.setImageSampler(0, image, filterQuality: .medium);

    shader.setFloat(0, size.width);
    shader.setFloat(1, size.height);

    shader.setFloat(2, image.width.toDouble());
    shader.setFloat(3, image.height.toDouble());

    shader.setFloat(4, backgroundColor.r);
    shader.setFloat(5, backgroundColor.g);
    shader.setFloat(6, backgroundColor.b);

    shader.setFloat(7, offsetY / size.height);

    final paint = Paint()..shader = shader;

    canvas.drawRect(Offset.zero & size, paint);
  }
}

@AppPreview(group: 'Detail Background (Mobile)', size: Size.fromWidth(500))
Widget detailBackgroundPreview() {
  double offsetY = 0;
  return StatefulBuilder(
    builder: (context, setState) {
      return Column(
        mainAxisSize: .min,
        children: [
          DetailBackground(
            backgroundColor: Colors.lightGreen,
            imageUrl: 'https://picsum.photos/400',
            height: 400,
            offsetY: offsetY,
          ),
          Slider(value: offsetY, min: 0, max: 800, onChanged: (value) => setState(() => offsetY = value)),
        ],
      );
    },
  );
}
