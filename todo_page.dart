
import 'package:flutter/material.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {

  // Contrôleur du champ de saisie
  final TextEditingController taskController =
  TextEditingController();

  // Liste qui contient les tâches
  final List<Map<String, dynamic>> tasks = [];

  // Ajouter une tâche
  void addTask() {

    String taskName = taskController.text.trim();

    if (taskName.isEmpty) {
      return;
    }

    setState(() {
      tasks.add({
        'title': taskName,
        'completed': false,
      });
    });

    taskController.clear();
  }

  // Supprimer une tâche
  void deleteTask(int index) {

    setState(() {
      tasks.removeAt(index);
    });

  }

  // Cocher ou décocher une tâche
  void toggleTask(int index) {

    setState(() {
      tasks[index]['completed'] =
      !tasks[index]['completed'];
    });

  }

  @override
  void dispose() {
    taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    int completedTasks = tasks
        .where((task) => task['completed'] == true)
        .length;

    int remainingTasks = tasks.length - completedTasks;

    return Scaffold(

      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text(
          'Ma Todo List',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // En-tête
            const Text(
              'Organise ta journée !',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Ajoute tes tâches et suis ta progression.',
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            // Statistiques
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(15),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    '$remainingTasks tâche(s) restante(s)',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '$completedTasks tâche(s) terminée(s) sur ${tasks.length}',
                    style: const TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 25),

            // Champ pour ajouter une tâche
            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: taskController,

                    decoration: InputDecoration(
                      hintText: 'Nouvelle tâche...',
                      filled: true,
                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),

                      contentPadding:
                      const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 15,
                      ),
                    ),

                    onSubmitted: (_) => addTask(),
                  ),
                ),

                const SizedBox(width: 10),

                IconButton(
                  onPressed: addTask,

                  icon: const Icon(
                    Icons.add,
                    color: Colors.white,
                  ),

                  style: IconButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    padding: const EdgeInsets.all(16),
                  ),
                ),

              ],
            ),

            const SizedBox(height: 25),

            // Titre de la liste
            const Text(
              'Mes tâches',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Affichage des tâches
            Expanded(
              child: tasks.isEmpty

                  ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Icon(
                      Icons.check_circle_outline,
                      size: 65,
                      color: Colors.grey,
                    ),

                    SizedBox(height: 10),

                    Text(
                      'Aucune tâche pour le moment',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                    ),

                  ],
                ),
              )

                  : ListView.builder(

                itemCount: tasks.length,

                itemBuilder: (context, index) {

                  final task = tasks[index];

                  bool isCompleted =
                  task['completed'];

                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.only(
                      bottom: 10,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(12),
                    ),

                    child: ListTile(

                      leading: Checkbox(
                        value: isCompleted,
                        activeColor: Colors.indigo,

                        onChanged: (_) {
                          toggleTask(index);
                        },
                      ),

                      title: Text(
                        task['title'],

                        style: TextStyle(
                          fontSize: 16,

                          decoration: isCompleted
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,

                          color: isCompleted
                              ? Colors.grey
                              : Colors.black,
                        ),
                      ),

                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                        ),

                        onPressed: () {
                          deleteTask(index);
                        },
                      ),

                    ),
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}
