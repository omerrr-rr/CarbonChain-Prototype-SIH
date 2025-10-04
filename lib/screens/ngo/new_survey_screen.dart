import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../providers/survey_provider.dart';
import '../../services/location_service.dart';

class NewSurveyScreen extends StatefulWidget {
  const NewSurveyScreen({super.key});

  @override
  State<NewSurveyScreen> createState() => _NewSurveyScreenState();
}

class _NewSurveyScreenState extends State<NewSurveyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _speciesController = TextEditingController();
  final _areaController = TextEditingController();
  final _soilSampleController = TextEditingController();

  double? _latitude;
  double? _longitude;
  bool _isGettingLocation = false;
  final List<String> _imageUrls = [];

  @override
  void dispose() {
    _speciesController.dispose();
    _areaController.dispose();
    _soilSampleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'New Survey Submission',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),

              // Species Input
              TextFormField(
                controller: _speciesController,
                decoration: const InputDecoration(
                  labelText: 'Species',
                  hintText: 'e.g., Rhizophora mangle',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.nature),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter species name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Area Input
              TextFormField(
                controller: _areaController,
                decoration: const InputDecoration(
                  labelText: 'Area (sq.m)',
                  hintText: 'e.g., 150.5',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.square_foot),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter area';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Soil Sample ID
              TextFormField(
                controller: _soilSampleController,
                decoration: const InputDecoration(
                  labelText: 'Soil Sample ID',
                  hintText: 'e.g., RS-001',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.science),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter soil sample ID';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // GPS Location Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'GPS Location',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (_latitude != null && _longitude != null) ...[
                        Text('Latitude: ${_latitude!.toStringAsFixed(6)}'),
                        Text('Longitude: ${_longitude!.toStringAsFixed(6)}'),
                        const SizedBox(height: 8),
                      ],
                      ElevatedButton.icon(
                        onPressed:
                            _isGettingLocation ? null : _getCurrentLocation,
                        icon: _isGettingLocation
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.location_on),
                        label: Text(_isGettingLocation
                            ? 'Getting Location...'
                            : 'Capture GPS Location'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Photos Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Project Photos',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (_imageUrls.isNotEmpty) ...[
                        Text('${_imageUrls.length} photo(s) selected'),
                        const SizedBox(height: 8),
                      ],
                      ElevatedButton.icon(
                        onPressed: _pickImages,
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Add Photos'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: Consumer<SurveyProvider>(
                  builder: (context, provider, child) {
                    return ElevatedButton(
                      onPressed: provider.isLoading ? null : _submitSurvey,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: provider.isLoading
                          ? const CircularProgressIndicator()
                          : const Text(
                              'Submit Survey',
                              style: TextStyle(fontSize: 16),
                            ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isGettingLocation = true;
    });

    final position = await LocationService.getCurrentLocation();

    setState(() {
      _isGettingLocation = false;
      if (position != null) {
        _latitude = position.latitude;
        _longitude = position.longitude;
      }
    });

    if (position == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to get location. Please check permissions.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _pickImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();

    setState(() {
      _imageUrls.addAll(images.map((image) => image.path));
    });
  }

  Future<void> _submitSurvey() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_latitude == null || _longitude == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please capture GPS location first'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      await context.read<SurveyProvider>().addSurvey(
            species: _speciesController.text,
            area: double.parse(_areaController.text),
            soilSampleId: _soilSampleController.text,
            latitude: _latitude!,
            longitude: _longitude!,
            imageUrls: _imageUrls,
          );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Survey submitted successfully!'),
            backgroundColor: Colors.green,
          ),
        );

        // Reset form
        _formKey.currentState!.reset();
        _speciesController.clear();
        _areaController.clear();
        _soilSampleController.clear();
        setState(() {
          _latitude = null;
          _longitude = null;
          _imageUrls.clear();
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error submitting survey: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
