package edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.config;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.mongodb.MongoDatabaseFactory;
import org.springframework.data.mongodb.core.SimpleMongoClientDatabaseFactory;

/**
 * Construye el cliente de MongoDB de forma EXPLÍCITA a partir de la URI de
 * Atlas. Se hace así porque la autoconfiguracion de Spring Boot 4 no estaba
 * tomando "spring.data.mongodb.uri" (se conectaba a localhost:27017).
 * Con @Value leemos la propiedad directamente del Environment (eso sí funciona)
 * y creamos el MongoClient + la fábrica de base de datos a mano.
 */
@Configuration
public class ConfiguracionMongo {

    @Value("${spring.data.mongodb.uri}")
    private String uri;

    @Value("${spring.data.mongodb.database:bd_monster_gr02}")
    private String database;

    @Bean
    public MongoClient mongoClient() {
        return MongoClients.create(uri);
    }

    @Bean
    public MongoDatabaseFactory mongoDatabaseFactory(MongoClient mongoClient) {
        return new SimpleMongoClientDatabaseFactory(mongoClient, database);
    }
}
