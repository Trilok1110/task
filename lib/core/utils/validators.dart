String? validateRequired(String? value) {
  if (value == null || value.isEmpty) return 'This field is required';
  return null;
}

String? validateMobile(String? value) {
  if (value == null || value.isEmpty) return 'Mobile is required';
  if (value.length != 10) return 'Mobile must be 10 digits';
  if (!RegExp(r'^[0-9]+$').hasMatch(value)) return 'Mobile must contain only numbers';
  return null;
}