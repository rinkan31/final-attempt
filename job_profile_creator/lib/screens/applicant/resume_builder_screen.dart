import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';

class ResumeBuilderScreen extends StatefulWidget {
  const ResumeBuilderScreen({super.key});

  @override
  State<ResumeBuilderScreen> createState() => _ResumeBuilderScreenState();
}

class _ResumeBuilderScreenState extends State<ResumeBuilderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _educationController = TextEditingController();
  final _experienceController = TextEditingController();
  final _skillsController = TextEditingController();
  final _achievementsController = TextEditingController();
  final _certificationsController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _educationController.dispose();
    _experienceController.dispose();
    _skillsController.dispose();
    _achievementsController.dispose();
    _certificationsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Resume Builder', style: AppTextStyles.heading2),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.filePdf),
            onPressed: _exportToPdf,
          ),
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.eye),
            onPressed: _previewResume,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPersonalInfoSection(),
              const SizedBox(height: 24),
              _buildEducationSection(),
              const SizedBox(height: 24),
              _buildExperienceSection(),
              const SizedBox(height: 24),
              _buildSkillsSection(),
              const SizedBox(height: 24),
              _buildAchievementsSection(),
              const SizedBox(height: 24),
              _buildCertificationsSection(),
              const SizedBox(height: 32),
              _buildSaveButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPersonalInfoSection() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Personal Information', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _nameController,
            label: 'Full Name',
            icon: FontAwesomeIcons.user,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _emailController,
            label: 'Email',
            icon: FontAwesomeIcons.envelope,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _phoneController,
            label: 'Phone',
            icon: FontAwesomeIcons.phone,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _addressController,
            label: 'Address',
            icon: FontAwesomeIcons.locationDot,
            maxLines: 2,
          ),
        ],
      ),
    );
  }

  Widget _buildEducationSection() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Education', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _educationController,
            label: 'Education Details',
            icon: FontAwesomeIcons.graduationCap,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceSection() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Experience', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _experienceController,
            label: 'Work Experience',
            icon: FontAwesomeIcons.briefcase,
            maxLines: 4,
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsSection() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Skills', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _skillsController,
            label: 'Technical Skills',
            icon: FontAwesomeIcons.code,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsSection() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Achievements', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _achievementsController,
            label: 'Notable Achievements',
            icon: FontAwesomeIcons.trophy,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildCertificationsSection() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Certifications', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _certificationsController,
            label: 'Professional Certifications',
            icon: FontAwesomeIcons.certificate,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      style: AppTextStyles.bodyText,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppTextStyles.caption,
        prefixIcon: FaIcon(icon, size: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _saveResume,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Text('Save Resume', style: AppTextStyles.buttonText),
      ),
    );
  }

  void _saveResume() {
    if (_formKey.currentState!.validate()) {
      // TODO: Implement save functionality
      Get.snackbar(
        'Success',
        'Resume saved successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void _exportToPdf() {
    // TODO: Implement PDF export functionality
    Get.snackbar(
      'Exporting',
      'Generating PDF...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _previewResume() {
    // TODO: Implement preview functionality
    Get.snackbar(
      'Preview',
      'Opening resume preview...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
