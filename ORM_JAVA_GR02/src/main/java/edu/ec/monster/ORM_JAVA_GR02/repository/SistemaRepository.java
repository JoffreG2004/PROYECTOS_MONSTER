package edu.ec.monster.ORM_JAVA_GR02.repository;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Sistema;
import org.springframework.data.jpa.repository.JpaRepository;

public interface SistemaRepository extends JpaRepository<Sistema, String> {
}
