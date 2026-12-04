import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:serviko_app/core/constants/app_colors.dart';
import 'package:serviko_app/core/constants/app_sizes.dart';
import 'package:serviko_app/core/theme/text_styles.dart';
import 'package:serviko_app/core/widgets/custom_app_bar.dart';
import 'package:serviko_app/features/provider/onboarding/domain/entities/provider_profile_entity.dart';
import 'package:serviko_app/features/provider/profile/presentation/cubit/edit_provider_details_cubit.dart';
import 'package:serviko_app/features/provider/profile/presentation/cubit/edit_provider_details_state.dart';
import 'package:serviko_app/features/provider/profile/presentation/cubit/provider_profile_cubit.dart';
import 'package:serviko_app/features/provider/profile/presentation/cubit/provider_profile_state.dart';
import 'package:serviko_app/features/provider/profile/presentation/widgets/banner_image_picker.dart';
import 'package:serviko_app/features/provider/profile/presentation/widgets/edit_provider_details_form.dart';
import 'package:serviko_app/injection_container.dart';

class EditProviderDetailsScreen extends StatefulWidget {
  const EditProviderDetailsScreen({super.key});

  @override
  State<EditProviderDetailsScreen> createState() =>
      _EditProviderDetailsScreenState();
}

class _EditProviderDetailsScreenState extends State<EditProviderDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _bioController;
  late TextEditingController _experienceController;
  bool _isDataLoaded = false;
  String? _bannerImageUrl;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _bioController = TextEditingController();
    _experienceController = TextEditingController();

    // Pre-fill existing details
    final profileCubit = context.read<ProviderProfileCubit>();
    if (profileCubit.state is ProviderProfileLoaded) {
      _fillData((profileCubit.state as ProviderProfileLoaded).profile);
    } else {
      profileCubit.fetchProviderProfile();
    }
  }

  void _fillData(ProviderProfileEntity profile) {
    if (!_isDataLoaded) {
      _titleController.text = profile.professionalTitle ?? '';
      _bioController.text = profile.about ?? '';
      _experienceController.text = profile.yearsOfExperience?.toString() ?? '';
      _isDataLoaded = true;
    }
    _bannerImageUrl = profile.bannerImageUrl;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bioController.dispose();
    _experienceController.dispose();
    super.dispose();
  }

  void _onSave(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      context.read<EditProviderDetailsCubit>().updateDetails(
        professionalTitle: _titleController.text.trim(),
        bio: _bioController.text.trim(),
        yearsOfExperience: int.tryParse(_experienceController.text.trim()) ?? 0,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditProviderDetailsCubit(
        updateProviderDetailsUseCase:
            InjectionContainer.instance.updateProviderDetailsUseCase,
        uploadBannerImageUseCase:
            InjectionContainer.instance.uploadBannerImageUseCase,
        deleteBannerImageUseCase:
            InjectionContainer.instance.deleteBannerImageUseCase,
      ),
      child: MultiBlocListener(
        listeners: [
          BlocListener<ProviderProfileCubit, ProviderProfileState>(
            listener: (context, profileState) {
              if (profileState is ProviderProfileLoaded) {
                _fillData(profileState.profile);
              }
            },
          ),
          BlocListener<EditProviderDetailsCubit, EditProviderDetailsState>(
            listener: (context, state) {
              if (state is EditProviderDetailsSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: AppColors.success,
                  ),
                );
                context.read<ProviderProfileCubit>().fetchProviderProfile();
                context.pop();
              } else if (state is EditProviderDetailsError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: AppColors.error,
                  ),
                );
              } else if (state is BannerImageUploadSuccess ||
                  state is BannerImageDeleteSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      state is BannerImageUploadSuccess
                          ? state.message
                          : (state as BannerImageDeleteSuccess).message,
                    ),
                    backgroundColor: AppColors.success,
                  ),
                );
                context.read<ProviderProfileCubit>().fetchProviderProfile();
              } else if (state is BannerImageUploadError ||
                  state is BannerImageDeleteError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      state is BannerImageUploadError
                          ? state.message
                          : (state as BannerImageDeleteError).message,
                    ),
                    backgroundColor: AppColors.error,
                  ),
                );
              }
            },
          ),
        ],
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: const CustomAppBar(title: 'Edit Provider Details'),
          body: SafeArea(
            child: BlocBuilder<ProviderProfileCubit, ProviderProfileState>(
              builder: (context, profileState) {
                if ((profileState is ProviderProfileLoading ||
                        profileState is ProviderProfileInitial) &&
                    !_isDataLoaded) {
                  return const Center(child: CircularProgressIndicator());
                }

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Banner Image Section
                      Text('Banner Image', style: AppTextStyles.h3),
                      const SizedBox(height: AppSizes.sm),

                      // Banner Image Picker Widget
                      BannerImagePicker(initialImageUrl: _bannerImageUrl),
                      const SizedBox(height: AppSizes.lg),
                      const Divider(color: AppColors.divider, thickness: 1.5),
                      const SizedBox(height: AppSizes.lg),

                      // Edit Provider Details Form
                      EditProviderDetailsForm(
                        formKey: _formKey,
                        titleController: _titleController,
                        bioController: _bioController,
                        experienceController: _experienceController,
                        onSave: () => _onSave(context),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
