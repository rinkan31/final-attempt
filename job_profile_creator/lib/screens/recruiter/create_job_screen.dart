import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';

class CreateJobScreen extends StatefulWidget {
  const CreateJobScreen({super.key});

  @override
  State<CreateJobScreen> createState() => _CreateJobScreenState();
}

class _CreateJobScreenState extends State<CreateJobScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _companyController = TextEditingController();
  final _locationController = TextEditingController();
  final _salaryController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _requirementsController = TextEditingController();
  final _benefitsController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _companyController.dispose();
    _locationController.dispose();
    _salaryController.dispose();
    _descriptionController.dispose();
    _requirementsController.dispose();
    _benefitsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Job Posting', style: AppTextStyles.heading2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBasicInfo(),
              const SizedBox(height: 24),
              _buildDescription(),
              const SizedBox(height: 24),
              _buildRequirements(),
              const SizedBox(height: 24),
              _buildBenefits(),
              const SizedBox(height: 32),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBasicInfo() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Basic Information', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _titleController,
            label: 'Job Title',
            icon: FontAwesomeIcons.briefcase,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _companyController,
            label: 'Company Name',
            icon: FontAwesomeIcons.building,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _locationController,
            label: 'Location',
            icon: FontAwesomeIcons.locationDot,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _salaryController,
            label: 'Salary Range',
            icon: FontAwesomeIcons.dollarSign,
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Job Description', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _descriptionController,
            label: 'Description',
            icon: FontAwesomeIcons.alignLeft,
            maxLines: 5,
          ),
        ],
      ),
    );
  }

  Widget _buildRequirements() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Requirements', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _requirementsController,
            label: 'Requirements',
            icon: FontAwesomeIcons.list,
            maxLines: 5,
          ),
        ],
      ),
    );
  }

  Widget _buildBenefits() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Benefits', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _benefitsController,
            label: 'Benefits',
            icon: FontAwesomeIcons.gift,
            maxLines: 5,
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
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'This field is required';
        }
        return null;
      },
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _submitForm,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Text('Post Job', style: AppTextStyles.buttonText),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // TODO: Implement job posting functionality
      Get.snackbar(
        'Success',
        'Job posted successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.back();
    }
  }
}
