# Documentación de la API de Mensajes

Esta API permite gestionar mensajes a través de endpoints RESTful.

**URL Base**: La URL base de la API dependerá de dónde se despliegue el servidor. Los endpoints listados a continuación son relativos a esa URL base.

---

## 1. Obtener todos los mensajes

Recupera una lista con todos los mensajes almacenados.

*   **Endpoint**: `GET /messages`
*   **Método**: `GET`
*   **Cuerpo de la Petición**: Ninguno.
*   **Respuesta Exitosa (200 OK)**:
    *   **Contenido**: Un array de objetos `Message`.
    *   **Ejemplo**:
        ```json
        [
            {
                "id": 1,
                "text": "¡Hola, equipo de Frontend!"
            },
            {
                "id": 2,
                "text": "Aquí está la documentación de la API."
            }
        ]
        ```

---

## 2. Crear un nuevo mensaje

Crea un nuevo mensaje y lo guarda en la base de datos.

*   **Endpoint**: `POST /messages`
*   **Método**: `POST`
*   **Cuerpo de la Petición**:
    *   **Tipo**: `application/json`
    *   **Contenido**: Un objeto `Message` sin el campo `id`. El `id` será generado automáticamente por el servidor.
    *   **Ejemplo**:
        ```json
        {
            "text": "Este es un mensaje nuevo desde el cliente."
        }
        ```
*   **Respuesta Exitosa (200 OK)**:
    *   **Contenido**: El objeto `Message` que fue creado, incluyendo el `id` asignado por el servidor.
    *   **Ejemplo**:
        ```json
        {
            "id": 3,
            "text": "Este es un mensaje nuevo desde el cliente."
        }
        ```

---

## 3. Obtener un mensaje por su ID

Busca y devuelve un único mensaje especificado por su `id`.

*   **Endpoint**: `GET /messages/{id}`
*   **Método**: `GET`
*   **Parámetros de URL**:
    *   `id` (obligatorio): El identificador único del mensaje que se desea obtener.
*   **Cuerpo de la Petición**: Ninguno.
*   **Respuestas**:
    *   **Éxito (200 OK)**:
        *   **Contenido**: El objeto `Message` correspondiente al `id` solicitado.
        *   **Ejemplo**: `GET /messages/1`
            ```json
            {
                "id": 1,
                "text": "¡Hola, equipo de Frontend!"
            }
            ```
    *   **No Encontrado (404 Not Found)**:
        *   Se devuelve este código de estado si no existe ningún mensaje con el `id` proporcionado. El cuerpo de la respuesta estará vacío.

---

## 4. Actualizar un mensaje existente

Modifica el contenido de un mensaje que ya existe, identificado por su `id`.

*   **Endpoint**: `PUT /messages/{id}`
*   **Método**: `PUT`
*   **Parámetros de URL**:
    *   `id` (obligatorio): El identificador único del mensaje que se desea actualizar.
*   **Cuerpo de la Petición**:
    *   **Tipo**: `application/json`
    *   **Contenido**: Un objeto `Message` con los nuevos datos.
    *   **Ejemplo**:
        ```json
        {
            "text": "Este es el contenido actualizado."
        }
        ```
*   **Respuestas**:
    *   **Éxito (200 OK)**:
        *   **Contenido**: El objeto `Message` con la información actualizada.
        *   **Ejemplo**:
            ```json
            {
                "id": 1,
                "text": "Este es el contenido actualizado."
            }
            ```
    *   **No Encontrado (404 Not Found)**:
        *   Se devuelve si no existe ningún mensaje con el `id` proporcionado.

---

## 5. Borrar un mensaje

Elimina un mensaje de la base de datos, identificado por su `id`.

*   **Endpoint**: `DELETE /messages/{id}`
*   **Método**: `DELETE`
*   **Parámetros de URL**:
    *   `id` (obligatorio): El identificador único del mensaje que se desea eliminar.
*   **Cuerpo de la Petición**: Ninguno.
*   **Respuestas**:
    *   **Éxito (200 OK)**:
        *   No devuelve contenido. El cuerpo de la respuesta estará vacío.
    *   **No Encontrado (404 Not Found)**:
        *   Se devuelve si no existe ningún mensaje con el `id` proporcionado.
