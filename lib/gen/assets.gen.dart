/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/app_icon_android.png
  AssetGenImage get appIconAndroid =>
      const AssetGenImage('assets/images/app_icon_android.png');

  /// File path: assets/images/app_icon_android_background.png
  AssetGenImage get appIconAndroidBackground =>
      const AssetGenImage('assets/images/app_icon_android_background.png');

  /// File path: assets/images/app_icon_android_foreground.png
  AssetGenImage get appIconAndroidForeground =>
      const AssetGenImage('assets/images/app_icon_android_foreground.png');

  /// File path: assets/images/app_icon_android_monochrome.png
  AssetGenImage get appIconAndroidMonochrome =>
      const AssetGenImage('assets/images/app_icon_android_monochrome.png');

  /// File path: assets/images/app_icon_ios.png
  AssetGenImage get appIconIos =>
      const AssetGenImage('assets/images/app_icon_ios.png');

  /// File path: assets/images/app_icon_ios_dark_transparent.png
  AssetGenImage get appIconIosDarkTransparent =>
      const AssetGenImage('assets/images/app_icon_ios_dark_transparent.png');

  /// File path: assets/images/app_icon_ios_tinted_grayscale.png
  AssetGenImage get appIconIosTintedGrayscale =>
      const AssetGenImage('assets/images/app_icon_ios_tinted_grayscale.png');

  /// File path: assets/images/onboarding_1.png
  AssetGenImage get onboarding1 =>
      const AssetGenImage('assets/images/onboarding_1.png');

  /// File path: assets/images/onboarding_2.png
  AssetGenImage get onboarding2 =>
      const AssetGenImage('assets/images/onboarding_2.png');

  /// File path: assets/images/onboarding_3.png
  AssetGenImage get onboarding3 =>
      const AssetGenImage('assets/images/onboarding_3.png');

  /// File path: assets/images/onboarding_4.png
  AssetGenImage get onboarding4 =>
      const AssetGenImage('assets/images/onboarding_4.png');

  /// File path: assets/images/placeholder.png
  AssetGenImage get placeholder =>
      const AssetGenImage('assets/images/placeholder.png');

  /// File path: assets/images/splash.png
  AssetGenImage get splash => const AssetGenImage('assets/images/splash.png');

  /// File path: assets/images/splash_12.png
  AssetGenImage get splash12 =>
      const AssetGenImage('assets/images/splash_12.png');

  /// File path: assets/images/welcome_auth_view.png
  AssetGenImage get welcomeAuthView =>
      const AssetGenImage('assets/images/welcome_auth_view.png');

  /// List of all assets
  List<AssetGenImage> get values => [
        appIconAndroid,
        appIconAndroidBackground,
        appIconAndroidForeground,
        appIconAndroidMonochrome,
        appIconIos,
        appIconIosDarkTransparent,
        appIconIosTintedGrayscale,
        onboarding1,
        onboarding2,
        onboarding3,
        onboarding4,
        placeholder,
        splash,
        splash12,
        welcomeAuthView
      ];
}

class $AssetsSvgsGen {
  const $AssetsSvgsGen();

  /// File path: assets/svgs/back_button.svg
  SvgGenImage get backButton =>
      const SvgGenImage('assets/svgs/back_button.svg');

  /// File path: assets/svgs/forward_button.svg
  SvgGenImage get forwardButton =>
      const SvgGenImage('assets/svgs/forward_button.svg');

  /// File path: assets/svgs/rat.svg
  SvgGenImage get rat => const SvgGenImage('assets/svgs/rat.svg');

  /// List of all assets
  List<SvgGenImage> get values => [backButton, forwardButton, rat];
}

class AppImages {
  const AppImages._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsSvgsGen svgs = $AssetsSvgsGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class SvgGenImage {
  const SvgGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
  }) : _isVecFormat = false;

  const SvgGenImage.vec(
    this._assetName, {
    this.size,
    this.flavors = const {},
  }) : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter: colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
