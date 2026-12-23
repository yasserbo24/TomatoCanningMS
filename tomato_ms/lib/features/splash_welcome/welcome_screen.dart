import 'package:material_ui/material_ui.dart';
import 'package:tomato_ms/core/theme/app_colors.dart';

class WelcomeScreen extends StatelessWidget {
  final VoidCallback? onCreateAccount;
  final VoidCallback? onSignIn;

  const WelcomeScreen({super.key, this.onCreateAccount, this.onSignIn});

  // Brand Header
  Widget _buildHeader() {
    return Row(
      children: [
        const Icon(Icons.eco_rounded, color: AppColors.mintWhite, size: 27),

        const SizedBox(width: 9),

        const Text(
          'TomatoFlow',
          style: TextStyle(
            color: AppColors.mintWhite,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),

        const Spacer(),

        const Text(
          'FIELD TO FACTORY',
          style: TextStyle(
            color: AppColors.sageGreen,
            fontSize: 9,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }

  // Hero Image
  Widget _buildHeroImage() {
    return AspectRatio(
      aspectRatio: 1.12,

      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),

        child: Container(
          decoration: BoxDecoration(
            color: AppColors.naturalGreen,
            border: Border.all(
              color: AppColors.sageGreen.withOpacity(0.35),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(25),
          ),

          child: Image.asset(
            'asset/images/Harvest-to-factory illustration.svg',
            fit: BoxFit.cover,

            errorBuilder: (context, error, stackTrace) {
              return const Center(
                child: Icon(
                  Icons.agriculture_rounded,
                  size: 90,
                  color: AppColors.mintWhite,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // Primary Button
  Widget _buildPrimaryButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,

      child: ElevatedButton(
        onPressed: onCreateAccount,

        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.mintWhite,
          foregroundColor: AppColors.forestGreen,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Create an Account',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFFB8CFC0),
              ),
            ),

            SizedBox(width: 12),

            Icon(Icons.arrow_forward_rounded, size: 20),
          ],
        ),
      ),
    );
  }

  // Secondary Button
  Widget _buildSecondaryButton() {
    return SizedBox(
      width: double.infinity,
      height: 54,

      child: OutlinedButton(
        onPressed: onSignIn,

        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.mintWhite,
          side: BorderSide(
            color: AppColors.sageGreen.withOpacity(0.6),
            width: 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),

        child: const Text(
          'Sign In',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Color(0xFFB8CFC0),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.deepForest,
              AppColors.darkGreen,
              AppColors.forestGreen,
            ],
          ),
        ),

        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),

                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 24,
                  ),

                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. Brand Header
                        _buildHeader(),

                        const SizedBox(height: 24),

                        // 2. Hero Illustration
                        _buildHeroImage(),

                        const SizedBox(height: 28),

                        // 3. Section Label
                        const Text(
                          'THE CONNECTED SUPPLY CHAIN',
                          style: TextStyle(
                            color: AppColors.sageGreen,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // 4. Main Heading
                        const Text(
                          'From Fresh Harvest\n'
                          'to Quality Production',
                          style: TextStyle(
                            color: AppColors.mintWhite,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            height: 1.15,
                            letterSpacing: -0.8,
                          ),
                        ),

                        const SizedBox(height: 16),

                        // 5. Description
                        const Text(
                          'One connected platform to manage tomato '
                          'supplies, factory production, and customer orders.',
                          style: TextStyle(
                            color: Color(0xFFB8CFC0),
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 32),

                        // 6. Create Account Button
                        _buildPrimaryButton(),

                        const SizedBox(height: 12),

                        // 7. Sign In Button
                        _buildSecondaryButton(),

                        const Spacer(),

                        const SizedBox(height: 30),

                        // 8. Footer
                        const Center(
                          child: Text(
                            'Smart management. Better production.',
                            style: TextStyle(
                              color: AppColors.sageGreen,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
