package com.example.demo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Esta es la interfaz del Repositorio.
 * Al extender JpaRepository<Message, Long>, Spring Data JPA nos proporcionará
 * automáticamente un conjunto completo de métodos CRUD para la entidad Message.
 * - Message: Es la clase de la entidad con la que trabajaremos.
 * - Long: Es el tipo de dato de la clave primaria de la entidad (el campo 'id').
 *
 * La anotación @Repository le indica a Spring que esta es una interfaz de repositorio
 * y que debe ser gestionada por el contenedor de Spring (para poder inyectarla en otros componentes).
 */
@Repository
public interface MessageRepository extends JpaRepository<Message, Long> {
    // ¡Eso es todo! No necesitamos escribir ninguna implementación.
    // Spring Data nos da métodos como:
    // - save(Message message): Guarda o actualiza un mensaje.
    // - findAll(): Devuelve todos los mensajes.
    // - findById(Long id): Busca un mensaje por su ID.
    // - deleteById(Long id): Borra un mensaje por su ID.
    // Y muchos más.
}
