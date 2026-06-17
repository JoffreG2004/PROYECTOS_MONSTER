package edu.ec.monster.ORM_JAVA_GR02.repository;

import edu.ec.monster.ORM_JAVA_GR02.modelo.UsuPer;
import edu.ec.monster.ORM_JAVA_GR02.modelo.UsuPerId;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UsuPerRepository extends JpaRepository<UsuPer, UsuPerId> {
}
