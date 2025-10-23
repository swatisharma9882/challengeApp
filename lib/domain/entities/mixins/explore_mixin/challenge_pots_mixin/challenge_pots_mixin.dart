import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/core/themes/images.dart';

mixin ChallengePotsMixin {
  var challengePodSelectedIndex = 0.obs;

  final List<Map<String, String>> challengePodTabs = [
    {'title': 'Active'},
    {'title': 'Available'},
    {'title': 'Completed'},
  ];
}
