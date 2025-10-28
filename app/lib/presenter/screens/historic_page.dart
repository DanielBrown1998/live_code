import 'package:app/data/repository/activities_repositories_impl.dart';
import 'package:app/domain/entities/activity.dart';
import 'package:app/presenter/screens/components/card_historic.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HistoricPage extends StatefulWidget {
  const HistoricPage({super.key});

  @override
  State<HistoricPage> createState() => _HistoricPageState();
}

class _HistoricPageState extends State<HistoricPage> {
  @override
  Widget build(BuildContext context) {
    final repository = Provider.of<ActivitiesRepositoryImpl>(context);
    final messenger = ScaffoldMessenger.of(context);

    void deleteActivity(Activity activity) {
      final snack = messenger.showSnackBar(
        const SnackBar(content: Text('Deleting activity...')),
      );
      repository.deleteActivity(activity.id).then((_) {
        snack.close();
        final successnack = messenger.showSnackBar(
          const SnackBar(content: Text('Activity deleted successfully!')),
        );
        Future.delayed(const Duration(seconds: 2), () {
          successnack.close();
        });
      });
    }

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return FutureBuilder(
            future: repository.getActivities(),
            builder: (BuildContext context, AsyncSnapshot<List> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('No activities found.'));
              } else {
                final activities = snapshot.data!;
                return ListView.builder(
                  itemCount: activities.length,
                  itemBuilder: (context, index) {
                    final Activity activity = activities[index];
                    return CardHistoric(
                      activity: activity,
                      function: deleteActivity,
                    );
                  },
                );
              }
            },
          );
        },
      ),
    );
  }
}
