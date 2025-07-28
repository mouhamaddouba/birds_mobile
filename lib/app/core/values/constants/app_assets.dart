import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter/material.dart';
import 'package:bird_matching_app/app/core/env/env_configs.dart';

@immutable
class AppAssets {
  static AppAssets? _instance;

  static final _assetsFlavors = 'assets/flavors/${EnvConfigs.currentFlavor}';
  static const _assetsCommon = 'assets/common';

  static final _imagesFlavors = '$_assetsFlavors/images';
  static final _iconsFlavors = '$_assetsFlavors/icons';

  static const _imagesCommon = '$_assetsCommon/images';
  static const _iconsCommon = '$_assetsCommon/icons';
  static const _iconsCommonContact = '$_assetsCommon/icons/contact';
  static const _iconsCommonFlags = '$_assetsCommon/icons/flags';
  static const _jsonsCommon = '$_assetsCommon/jsons';
  static const _svgsCommon = '$_assetsCommon/svgs';

  ///region Fonts

  ///endregion Fonts

  ///region Icons

  static const notification = '$_iconsCommon/ic_notification.svg';
  static const bird = '$_iconsCommon/ic_bird.svg';
  static const article = '$_iconsCommon/ic_article.svg';
  static const boxAdd = '$_iconsCommon/ic_box_add.svg';
  static const cart = '$_iconsCommon/ic_cart.svg';
  static const healthy = '$_iconsCommon/healthy_icon.svg';
  static const sick = '$_iconsCommon/sick_icon.svg';
  static const sold = '$_iconsCommon/sold_icon.svg';
  static const dead = '$_iconsCommon/dead_icon.svg';
  static const transferOrders = '$_iconsCommon/ic_transfer_orders.svg';
  static const account = '$_iconsCommon/ic_account.svg';
  static const mobile = '$_iconsCommon/ic_mobile.svg';
  static const call = '$_iconsCommon/ic_call.svg';
  static const clipboard = '$_iconsCommon/ic_clipboard.svg';
  static const logout = '$_iconsCommon/ic_logout.svg';
  static const galleryAdd = '$_iconsCommon/ic_gallery_add.svg';
  static const transfer = '$_iconsCommon/ic_transfer.svg';
  static const accepted = '$_iconsCommon/ic_accepted.png';
  static const ready = '$_iconsCommon/ic_ready.png';
  static const shipped = '$_iconsCommon/ic_shipped.png';
  static const delivered = '$_iconsCommon/ic_delivered.png';

  ///endregion Icons

  ///region Images

  static final slogan = '$_imagesFlavors/img_slogan.png';
  static final splashBackground = '$_imagesFlavors/img_splash_background.png';
  static final birdsBackground = '$_imagesFlavors/img_birds_splash_background.jpg';
  static final logo = '$_imagesFlavors/img_logo.png';
  static final worker = '$_imagesFlavors/img_worker.png';
  static final homeBackground = '$_imagesFlavors/img_home_background.png';
  static final accountBackground = '$_imagesFlavors/img_account_background.png';
  static final transferBackground = '$_imagesFlavors/img_transfer_background.png';
  static final cartBackground = '$_imagesFlavors/img_cart_background.png';
  static final homeAdd = '$_imagesFlavors/img_home_add.png';
  static final homeOrders = '$_imagesFlavors/img_home_orders.png';
  static final homeTransfer = '$_imagesFlavors/img_home_transfer.png';
  static final homeAccount = '$_imagesFlavors/img_home_account.png';
  static final profileTest = '$_imagesFlavors/img_profile_test.png';
  static final product = '$_imagesFlavors/img_product.png';
  static final branch = '$_imagesFlavors/img_branch.png';
  static final repo = '$_imagesFlavors/img_repo.png';

  ///endregion Images

  ///region Svgs

  ///endregion Svgs

  const AppAssets._();

  static AppAssets getInstance() {
    _instance ??= const AppAssets._();

    return _instance!;
  }

  static final imageDefault = '$_imagesFlavors/logo/img_logo_white.png';
  static final imageTest = '$_imagesFlavors/image_test.png';
}

