import 'package:app/domain/entities/activity.dart';

abstract class ActivitiesRepository {
  Future<void> addActivity(Activity activity);
  Future<List<Activity>> getActivities();
  Future<void> deleteActivity(String id);
}
