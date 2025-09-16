package com.github.pedrokgs.todo_list_simples

import com.github.pedrokgs.todo_list_simples.models.Task
import com.github.pedrokgs.todo_list_simples.repositories.TaskRepository
import com.github.pedrokgs.todo_list_simples.service.TaskService
import org.junit.jupiter.api.Test
import org.mockito.Mockito.mock
import org.mockito.Mockito.`when`
import org.springframework.boot.test.context.SpringBootTest
import java.time.LocalDateTime
import kotlin.test.assertEquals

@SpringBootTest
class TodoListSimplesApplicationTests {

    private val repository = mock(TaskRepository::class.java);
    private val service = TaskService(repository);

	@Test
    fun `deve retornar todas as tasks`(){
        val tasks = listOf(Task(title = "Fazer lição", category = "Estudos", dueDate = LocalDateTime.now()));
        `when`(repository.findAll()).thenReturn(tasks);

        val result = service.getAll();
        assertEquals(1, result.size);
        assertEquals("Fazer lição", result[0].title);
    }

}
