package com.github.pedrokgs.todo_list_simples.service

import com.github.pedrokgs.todo_list_simples.models.Task
import com.github.pedrokgs.todo_list_simples.repositories.TaskRepository
import org.springframework.stereotype.Service

@Service
class TaskService(val repository: TaskRepository) {
    fun getAll(): List<Task> = repository.findAll();

    fun getById(id:Long) : Task = repository.findById(id).orElseThrow();

    fun create(task: Task): Task = repository.save<Task>(task);

    fun update(id: Long, updated: Task): Task {
        val task = repository.findById(id).orElseThrow();
        val updatedTask = task.copyWith(
            title = updated.title,
            category = updated.category,
            done = updated.done,
        );
        return repository.save(updatedTask);
    }

    fun delete(id:Long) = repository.deleteById(id);
}