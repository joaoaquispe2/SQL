# Fundamentos :bar_chart:

Antes de comenzar con SQL, aprenderemos algunos conceptos muy relevantes referentes a bases de datos, sus elementos, relaciones entre los mismos y conceptos básicos a tener en cuenta

### :thinking: DBMS (Sistema Gestor de Bases de Datos)

Las bases de datos no hacen nada por sí solas, se necesita un programa que permita administralas, insertando tablas, eliminando datos, guardando elementos, protegiendo la información, etc. Algunos ejemplos de DBMS son:  
- MySQL
- PostgreSQL
- SQL Server
- Oracle
- SQLite

Cada vez que escribes un comando, no estas hablando con la base de datos, sino que le das un orden al DBMS para que busque esa información.

```sql
SELECT*FROM estudiantes;
```

### :thinking::thinking: Bases de Datos Relacionales

Una base de datos relacional organiza la información en tablas. Recibe el nombre de relacional porque las tablas se relacionan entre sí. Por ejemplo, al tener las tablas siguientes: 

| **Estudiantes** | **Curso** | **Matrícula** |
| --- | --- | --- |
| ID_Estudiante | ID_Curso | ID_Estudiante |
| Nombre_Estudiante | Nombre_Curso | ID_Curso |

La tabla Matrículas conecta estudiantes con cursos. Gracias a esas relaciones sabemos: Juan lleva Matemáticas, sin repetir toda la información innecesariamente

### :white_check_mark: Elementos Bases de Datos Relacionales

1. **Tablas, Filas y Columnas**

Una tabla es como una hoja de Excel, estas contienen los dos elementos principales:
- Las columnas representan los atributos: ID, Nombre, Edad
- Las filas representan los registros: 1, Juan, 20

| ID | Nombre | Edad |
| --- | --- | --- |
| 1 | Juan | 20 |
| 2 | Ana | 19 |
| 3 | Luis | 21 |

2. **Clave Primaria (Primary Key)**

Cada fila necesita una forma única de identificarse. Para eso existe la Clave Primaria, esta permite darle a las tablas un indicador que no puede repetirse. La clave primaria debe cumplir los siguientes requisitos: Ser única, no repetirse, no ser NULL (nula)

| ID | Nombre |
| --- | --- |
| 1 | Juan |
| 2 | Ana |
| 3 | Luis |

3. **Clave Foránea (Foreign Key)**

Es uno de los elementos más importantes de las bases de datos relacionales. Una clave foránea es una columna que apunta a la clave primaria de otra tabla. El valor 2 significa que este registro pertenece al estudiante cuyo ID es 2. No se guarda el nombre del estudiante, pues esto implicaría una repetición de información irrelevante, se guarda únicamente el identificador de ese alumno, con el que se puede acceder a su información sin problemas

| ID | Nombre |
| --- | --- |
| 1 | Juan |
| 2 | Ana |

| ID_Matricula | ID_Estudiante |
| --- | --- |
| 1 | 2 |

### :left_right_arrow: Cardinalidad

La cardinalidad responde a la pregunta: ¿Cuántos registros de una tabla pueden relacionarse con otra? Existen tres tipos principales:

1. **Uno a Uno (1:1)** 

```
Persona <-1------1-> Pasaporte
```

Una persona tiene un pasaporte - Un pasaporte pertenece a una persona.

2. **Uno a Muchos (1:N)** 

```
Profesor <-1------N-> Curso
```

Un profesor puede enseñar muchos cursos - Cada curso tiene un profesor.

3. **Muchos a Muchos (N:M)** 

```
Estudiante <-M------N-> Curso
Estudiante <-1------M-> Matrícula <-N------1-> Curso
```

Muchos estudiantes pueden llevar muchos cursos. Por eso existe una tabla intermedia (como Matrículas) que conecta ambos

### :brown_circle: Entity Relationship Diagram

Un diagrama Entidad-Relación es una representación gráfica de los datos de un sistema y cómo se relacionan entre sí. Muestra entidades (objetos o cosas importantes), atributos (propiedades de esas entidades), relaciones (vínculos entre entidades) y cardinalidades (cuántas instancias de una entidad se asocian con otra)

1. **Entidad:** Se representa mediante un cuadrado y este es la base del digrama, de donde los atributos estarán sujetos
2. **Atributo Simple:** Se representa mediante un óvalo, este muestra una característica simple y única de la Entidad
3. **Atributo Compuesto:** Se representa mediante un óvalo de igual manera, este representa un atributo que contiene otros sub atributos, por esta razón está relacionado con otros atributos
4. **Atributo Multivalor:** Se representa mediante un óvalo doble, este representa que una Entidad puede tener varios atributos de este tipo
5. **Atributo Derivado:** Se representa mediante un óvalo de líneas punteadas, este representa un atributo que puede obtenerse mediante otro
6. **Atributo Clave:** Se representa con un óvalo y un subrayado sobre el nombre del atributo, representa el Primary Key de la Entidad

<img src ="../Images/1.%20Fundamentals/Diagrama%20ER.png" height = 400>
