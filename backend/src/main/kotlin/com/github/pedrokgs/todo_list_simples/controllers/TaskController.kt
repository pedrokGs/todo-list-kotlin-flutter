package com.github.pedrokgs.todo_list_simples.controllers

import com.github.pedrokgs.todo_list_simples.models.Task
import com.github.pedrokgs.todo_list_simples.repositories.TaskRepository
import com.github.pedrokgs.todo_list_simples.service.TaskService
import org.springframework.web.bind.annotation.DeleteMapping
import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.PatchMapping
import org.springframework.web.bind.annotation.PathVariable
import org.springframework.web.bind.annotation.PostMapping
import org.springframework.web.bind.annotation.PutMapping
import org.springframework.web.bind.annotation.RequestBody
import org.springframework.web.bind.annotation.RequestMapping
import org.springframework.web.bind.annotation.RestController

@RestController
@RequestMapping("/tasks")
class TaskController (val service: TaskService){
    @GetMapping
    fun getAll(): List<Task> = service.getAll();

    @GetMapping("/{id}")
    fun getById(@PathVariable id: Long): Task = service.getById(id);

    @PostMapping
    fun create(@RequestBody task: Task): Task = service.create(task);

    @PatchMapping("/{id}")
    fun update(@PathVariable id: Long, @RequestBody task: Task): Task = service.update(id, task);

    @DeleteMapping("/{id}")
    fun delete(@PathVariable id: Long) = service.delete(id);
}