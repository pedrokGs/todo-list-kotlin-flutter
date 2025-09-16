package com.github.pedrokgs.todo_list_simples

import org.springframework.boot.autoconfigure.SpringBootApplication
import org.springframework.boot.runApplication

@SpringBootApplication
class TodoListSimplesApplication

fun main(args: Array<String>) {
	runApplication<TodoListSimplesApplication>(*args)
}
