package com.github.pedrokgs.todo_list_simples.repositories

import com.github.pedrokgs.todo_list_simples.models.Task
import org.springframework.data.jpa.repository.JpaRepository
import org.springframework.stereotype.Repository

@Repository
interface TaskRepository : JpaRepository<Task, Long>