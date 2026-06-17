package edu.ec.monster.ORM_JAVA_GR02.repository;

import edu.ec.monster.ORM_JAVA_GR02.modelo.OpcPer;
import edu.ec.monster.ORM_JAVA_GR02.modelo.OpcPerId;
import org.springframework.data.jpa.repository.JpaRepository;

public interface OpcPerRepository extends JpaRepository<OpcPer, OpcPerId> {
}
