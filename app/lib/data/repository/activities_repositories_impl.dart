import 'package:app/domain/entities/activity.dart';
import 'package:app/domain/repository/activities_repositories.dart';
import 'package:flutter/material.dart';

class ActivitiesRepositoryImpl
    with ChangeNotifier
    implements ActivitiesRepository {
  final List<Activity> _activities = [];

  @override
  Future<void> addActivity(Activity activity) async {
    await Future.delayed(const Duration(seconds: 1));
    _activities.add(activity);

    notifyListeners();
  }

  @override
  Future<List<Activity>> getActivities() async {
    return _activities;
  }

  @override
  Future<void> deleteActivity(String id) async {
    _activities.removeWhere((activity) => activity.id == id);
    notifyListeners();
  }
}
