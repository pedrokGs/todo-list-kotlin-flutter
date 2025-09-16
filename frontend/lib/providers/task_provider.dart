import 'package:flutter/cupertino.dart';
import 'package:frontend/models/task.dart';
import 'package:frontend/services/task_service.dart';

class TaskProvider extends ChangeNotifier{
  final TaskService _taskService;
  TaskProvider(this._taskService);

  bool _isLoading = false;
  List<Task> _tasks = [];

  bool get isLoading => _isLoading;

  List<Task> get tasks => _tasks;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    try {
      _tasks = await _taskService.fetchTasks();
    } catch (e) {
      throw Exception("Erro ao carregar tasks");
    } finally{
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addTask(Task task) async{
    _isLoading = true;
    notifyListeners();
    try{
      final newTask = await _taskService.addTask(task);
      _tasks.add(newTask);
    } catch(e){
      throw Exception("Erro ao adicionar task");
    } finally{
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateTask(Task task) async{
    _isLoading = true;
    notifyListeners();
    try{
      final updatedTask = await _taskService.updateTask(task);
      final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
      if (index != -1) {
        _tasks[index] = updatedTask;
      }
    } catch(e){
      throw Exception("Erro ao atualizar task");
    } finally{
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteTask(int id) async{
    _isLoading = true;
    notifyListeners();
    try{
      await _taskService.deleteTask(id);
      _tasks.removeWhere((task) => task.id == id);
    } catch(e){
      throw Exception("Erro ao deletar task");
    } finally{
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleDone(bool done, String id) async{
    _isLoading = true;
    notifyListeners();
    try{
      final updatedTask = await _taskService.toggleDone(done, id);
      final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
      if (index != -1) {
        _tasks[index] = updatedTask;
      }
    } catch(e){
      throw Exception("Erro ao atualizar done");
    } finally{
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Task?> getTaskById(int id) async{
    _isLoading = true;
    notifyListeners();
    try{
      final task = await _taskService.fetchTaskById(id);
      return task;
    } catch(e){
      throw Exception("Erro ao pegar task");
    } finally{
      _isLoading = false;
      notifyListeners();
    }
  }
}