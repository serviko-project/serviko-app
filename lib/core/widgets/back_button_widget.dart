import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:serviko_app/core/constants/app_colors.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (context.canPop()) {
          context.pop();
        }
      },
      child: const Icon(
        Icons.arrow_back_ios_new_rounded,
        size: 20,
        color: AppColors.textPrimary,
      ),
    );
  }
}
