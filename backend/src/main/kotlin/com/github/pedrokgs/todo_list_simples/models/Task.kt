package com.github.pedrokgs.todo_list_simples.models

import jakarta.persistence.Entity
import jakarta.persistence.GeneratedValue
import jakarta.persistence.GenerationType
import jakarta.persistence.Id
import java.time.LocalDateTime

@Entity
data class Task (
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    var id: Long = 0,
    var title: String,
    var category: String,
    var createdAt: LocalDateTime = LocalDateTime.now(),
    var dueDate: LocalDateTime,
    var done: Boolean = false,
)

{
    fun copyWith(
        title: String? = null,
        category: String? = null,
        done: Boolean? = null
    ): Task {
        return this.copy(
            title = title ?: this.title,
            category = category ?: this.category,
            done = done ?: this.done
        )
    }
}