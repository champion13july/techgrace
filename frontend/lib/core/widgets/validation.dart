import 'package:flutter/material.dart';

FormFieldValidator emailValidator() {
  return (value) {
    if (value!.isEmpty) {
      return "Please enter email address";
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value)) {
      return "Please enter a valid email address";
    }
    return null;
  };
}

FormFieldValidator userNameValidation() {
  return (value) {
    if (value!.isEmpty) {
      return 'Enter a valid UserName!';
    }
    if (value.length <= 3) {
      return 'Enter a valid UserName!';
    }
    return null;
  };
}

FormFieldValidator mobileNumberValidation() {
  return (value) {
    if (value!.isEmpty) {
      return 'Enter a valid Mobile Number!';
    }
    if (value.length != 10) {
      return 'Enter a 10 Digit Mobile Number!';
    }
    return null;
  };
}

FormFieldValidator passwordValidation() {
  return (value) {
    final emailRegex = RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');
    if (value!.isEmpty) {
      return 'Enter a valid Password!';
    }
    if (!emailRegex.hasMatch(value)) {
      return 'Enter at least 8 characters that contains a small case letter, an upper case letter, a special character and numeric digits';
    }
    if (value.length < 8) {
      return 'Enter at least 8 characters !';
    }
    return null;
  };
}
