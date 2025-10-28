import 'package:app/core/helpers/tipos.dart';
import 'package:app/data/repository/activities_repositories_impl.dart';
import 'package:app/domain/entities/activity.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ActivitiesPage extends StatefulWidget {
  const ActivitiesPage({super.key});

  @override
  State<ActivitiesPage> createState() => _ActivitiesPageState();
}

class _ActivitiesPageState extends State<ActivitiesPage> {
  final _formKey = GlobalKey<FormState>();
  final items = List.generate(
    Tipos.tipos.length,
    (index) => DropdownMenuItem(
      value: Tipos.tipos[index],
      child: Text(Tipos.tipos[index]),
    ),
  );

  //como o exercicio exige que essa informacao persista apos o usuario navegar para outra tela,
  //decidi usar TextEditingController para gerenciar o estado dos campos do formulario
  //assim, mesmo que o usuario navegue para outra tela e volte, os dados inseridos permanecem
  //mediante isso, nao limpei os controllers apos o salvamento

  TextEditingController typeController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController durationController = TextEditingController();
  TextEditingController notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final messenger = ScaffoldMessenger.of(context);
    final repository = Provider.of<ActivitiesRepositoryImpl>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Activities')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Flexible(
                        flex: 3,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Flexible(
                              flex: 4,
                              child: FittedBox(
                                child: Text('Tipo de Atividade:'),
                              ),
                            ),
                            Flexible(
                              flex: 6,
                              child: DropdownButtonFormField<String>(
                                items: items,
                                initialValue: items.first.value,
                                onChanged: (value) {
                                  debugPrint('Selecionou o tipo $value');
                                  typeController.text = value ?? '';
                                },
                                decoration: InputDecoration(
                                  labelText: 'Tipo de Atividade',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Flexible(
                        flex: 3,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Flexible(
                              flex: 4,
                              child: FittedBox(
                                child: Text('Duracao (minutos):'),
                              ),
                            ),
                            Flexible(
                              flex: 6,
                              child: TextFormField(
                                controller: durationController,
                                decoration: InputDecoration(
                                  labelText: 'Duracao (minutos)',
                                ),
                                keyboardType: TextInputType.number,
                                onChanged: (value) {
                                  debugPrint('Duracao alterada para $value');
                                  durationController.text = value;
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Por favor, insira a duracao';
                                  }
                                  final number = int.tryParse(value);
                                  if (number == null || number <= 0) {
                                    return 'Por favor, insira um numero valido';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Flexible(
                        flex: 3,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Flexible(
                              flex: 4,
                              child: FittedBox(child: Text('Notas:')),
                            ),
                            Flexible(
                              flex: 6,
                              child: TextFormField(
                                controller: notesController,
                                decoration: InputDecoration(labelText: 'Notas'),
                                keyboardType: TextInputType.multiline,
                                maxLines: 3,
                                onChanged: (value) {
                                  debugPrint('Notas alterada para $value');
                                  notesController.text = value;
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Por favor, insira as notas';
                                  }
                                  final number = int.tryParse(value);
                                  if (number == null || number <= 0) {
                                    return 'Por favor, insira um numero valido';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        flex: 3,
                        child: Center(
                          child: ElevatedButton(
                            onPressed: () {
                              debugPrint('Selecionar Data');
                              showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime(2100),
                              ).then((selectedDate) {
                                if (selectedDate != null) {
                                  debugPrint('Data selecionada: $selectedDate');
                                  dateController.text = selectedDate
                                      .toIso8601String();
                                }
                              });
                            },
                            child: Text('Selecionar Data'),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Flexible(
                        flex: 3,
                        child: Center(
                          child: ElevatedButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                debugPrint(
                                  'Salvando a atividade do tipo ${typeController.text}',
                                );
                                final Activity activity = Activity(
                                  id: DateTime.now().millisecondsSinceEpoch
                                      .toString(),
                                  type: typeController.text,
                                  date: dateController.text.isNotEmpty
                                      ? DateTime.parse(dateController.text)
                                      : DateTime.now(),
                                  duration: Duration(
                                    minutes: int.parse(durationController.text),
                                  ),
                                  note: double.parse(notesController.text),
                                );
                                final snackbar = messenger.showSnackBar(
                                  SnackBar(
                                    content: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Text('Salvando atividade...'),
                                        SizedBox(width: 16),
                                        CircularProgressIndicator(),
                                      ],
                                    ),
                                  ),
                                );
                                await repository.addActivity(activity);
                                snackbar.close();
                                debugPrint('Atividade salva: $activity');
                                if (!context.mounted) return;
                                messenger.showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Atividade salva com sucesso!',
                                    ),
                                  ),
                                );
                              }
                            },
                            child: Text('Salvar Atividade'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
