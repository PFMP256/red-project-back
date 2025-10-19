package com.example.demo;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

/**
 * Esta clase es ahora una "Entidad" de JPA.
 * @Entity le dice a Spring que esta clase se mapea a una tabla en la base de datos.
 * El nombre de la tabla por defecto será el nombre de la clase, en este caso "Message".
 */
@Entity
public class Message {

    /**
     * @Id marca este campo como la clave primaria de la tabla.
     * @GeneratedValue le dice a JPA cómo se debe generar el valor de esta clave.
     * GenerationType.IDENTITY significa que la base de datos se encargará de
     * auto-incrementar el valor, lo cual es común en muchas bases de datos SQL.
     */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String text;

    // JPA requiere un constructor sin argumentos.
    public Message() {}

    // Constructor con argumentos para facilidad de uso.
    public Message(String text) {
        this.text = text;
    }

    // Getters y Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getText() {
        return text;
    }

    public void setText(String text) {
        this.text = text;
    }
}
