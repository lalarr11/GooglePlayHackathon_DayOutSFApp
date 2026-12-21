// create_route_form.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dayout/app_theme.dart';

/// Full-screen form for creating a new route.
///
/// Pushed from the "Add Route" floating action button on [HomePage].
/// Collects a name, description, and difficulty for the route, then
/// hands the result back via [Navigator.pop] so the caller can decide
/// how to persist it (local db, API call, etc.).
class CreateRouteForm extends StatefulWidget {
  const CreateRouteForm({super.key});

  @override
  State<CreateRouteForm> createState() => _CreateRouteFormState();
}

class _CreateRouteFormState extends State<CreateRouteForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  double _time = 1; // index into _timeLabels
  double _budget = 1; // index into _budgetLabels
  double _groupSize = 1; // people
  bool _isSaving = false;

  static const List<String> _timeLabels = [
    '<1hr', '1hr', '2hr', '3hr', '4hr', '5hr', '6hr', '7hr', '8+hr',
  ];
  static const List<String> _budgetLabels = [
    '\$0', '\$20', '\$40', '\$60', '\$80', '\$100+',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    // TODO: replace with real persistence (local storage, API, etc.)
    final newRoute = {
      'name': _nameController.text.trim(),
      'description': _descriptionController.text.trim(),
      'time': _timeLabels[_time.round() - 1],
      'budget': _budgetLabels[_budget.round() - 1],
      'groupSize': _groupSize.round(),
    };
    await Future<void>.delayed(const Duration(milliseconds: 300));

    if (!mounted) return;
    setState(() => _isSaving = false);
    Navigator.pop(context, newRoute);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Route'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.appBarGradient,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            Text(
              'Route Details',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.ink,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),

            // Route name
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Route name',
                hintText: 'e.g. Sunset Bay Loop',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.blue, width: 1.6),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please give your route a name';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // Description
            TextFormField(
              controller: _descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Description',
                hintText: 'What makes this route worth doing?',
                filled: true,
                fillColor: AppColors.white,
                alignLabelWithHint: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.blue, width: 1.6),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Add a short description';
                }
                return null;
              },
            ),
            const SizedBox(height: 28),

            // Time
            Text(
              'Time: ${_timeLabels[_time.round() - 1]}',
              style: GoogleFonts.fredoka(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
            Slider(
              value: _time,
              min: 1,
              max: _timeLabels.length.toDouble(),
              divisions: _timeLabels.length - 1,
              label: _timeLabels[_time.round() - 1],
              onChanged: (value) => setState(() => _time = value),
            ),
            const SizedBox(height: 20),

            // Budget
            Text(
              'Budget: ${_budgetLabels[_budget.round() - 1]}',
              style: GoogleFonts.fredoka(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
            Slider(
              value: _budget,
              min: 1,
              max: _budgetLabels.length.toDouble(),
              divisions: _budgetLabels.length - 1,
              label: _budgetLabels[_budget.round() - 1],
              onChanged: (value) => setState(() => _budget = value),
            ),
            const SizedBox(height: 20),

            // Group size
            Text(
              'Group Size: ${_groupSize.round()}',
              style: GoogleFonts.fredoka(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
            Slider(
              value: _groupSize,
              min: 1,
              max: 15,
              divisions: 14,
              label: '${_groupSize.round()}',
              onChanged: (value) => setState(() => _groupSize = value),
            ),
            const SizedBox(height: 32),

            // Stops placeholder — hook up to your map/stop-picker flow later.
            OutlinedButton.icon(
              onPressed: () {
                // TODO: open stop/waypoint picker (e.g. tap points on MapWidget)
              },
              icon: const Icon(Icons.add_location_alt_outlined, color: AppColors.blueDark),
              label: Text(
                'Add stops on the map',
                style: GoogleFonts.openSans(color: AppColors.blueDark),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.blueDark,
                side: const BorderSide(color: AppColors.blue),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
            const SizedBox(height: 36),

            // Save / Cancel
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isSaving ? null : () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.inkSoft,
                      side: const BorderSide(color: AppColors.divider),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _submit,
                    child: _isSaving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.4,
                              valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                            ),
                          )
                        : const Text('Save Route'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}