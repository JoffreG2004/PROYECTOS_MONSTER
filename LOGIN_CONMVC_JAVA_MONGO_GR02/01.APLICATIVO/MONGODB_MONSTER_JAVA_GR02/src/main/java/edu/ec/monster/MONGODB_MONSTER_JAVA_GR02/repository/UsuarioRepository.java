package edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.repository;

import edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.modelo.Usuario;
import org.springframework.data.mongodb.repository.MongoRepository;

/**
 * Repositorio Mongo. El id es el codigoUsuario (mapeado a _id),
 * por lo que findById/save/count vienen listos sin escribir consultas.
 */
public interface UsuarioRepository extends MongoRepository<Usuario, String> {
}
