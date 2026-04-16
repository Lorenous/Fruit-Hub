import 'package:fruits_hub/core/utils/app_images.dart';

class HomeBottomBarEntity {
  final String activeImage, inActiveImage, label;

  HomeBottomBarEntity({
    required this.activeImage,
    required this.inActiveImage,
    required this.label,
  });
}

List<HomeBottomBarEntity> get homeBottomBarItems => [
  HomeBottomBarEntity(
    activeImage: AppImages.imagesHomeFilled,
    inActiveImage: AppImages.imagesHomeOutlined,
    label: 'الرئيسية',
  ),
  HomeBottomBarEntity(
    activeImage: AppImages.imagesProductsFilled,
    inActiveImage: AppImages.imagesProductsOutlined,
    label: 'المنتجات',
  ),
  HomeBottomBarEntity(
    activeImage: AppImages.imagesCartFilled,
    inActiveImage: AppImages.imagesCartOutlined,
    label: 'سلة التسوق',
  ),
  HomeBottomBarEntity(
    activeImage: AppImages.imagesUserFilled,
    inActiveImage: AppImages.imagesUserOutlined,
    label: 'حسابي',
  ),
];
