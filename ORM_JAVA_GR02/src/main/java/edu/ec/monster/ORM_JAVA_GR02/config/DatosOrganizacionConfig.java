package edu.ec.monster.ORM_JAVA_GR02.config;

import java.time.LocalDate;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.annotation.Order;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.transaction.annotation.Transactional;

@Configuration
public class DatosOrganizacionConfig {

    private static final String[] CARGOS_BASE = {
            "Analista de Requisitos",
            "Desarrollador Backend",
            "Desarrollador Frontend",
            "Administrador de Datos",
            "Especialista QA",
            "Coordinador de Procesos",
            "Asistente Operativo",
            "Consultor Funcional",
            "Documentador Técnico",
            "Soporte Aplicativo"
    };

    @Bean
    @Order(0)
    CommandLineRunner prepararDatosOrganizacion(JdbcTemplate jdbcTemplate) {
        return args -> sembrarDatos(jdbcTemplate);
    }

    @Transactional
    void sembrarDatos(JdbcTemplate jdbcTemplate) {
        sembrarEmpleadosExtra(jdbcTemplate);
        sembrarDepartamentos(jdbcTemplate);
        sembrarCargos(jdbcTemplate);
        asignarCargosEmpleados(jdbcTemplate);
        sembrarFamiliares(jdbcTemplate);
    }

    private void sembrarEmpleadosExtra(JdbcTemplate jdbcTemplate) {
        Object[][] empleados = {
                {"E12", "Flores", "Daniela", "Alejandra", "1994-02-12", "Av. Naciones Unidas 120", "0992000012", "dflores@monster.edu.ec", "0102030413", "empleado12.jpg"},
                {"E13", "Mendoza", "Rafael", "David", "1990-05-04", "Calle Quito 45", "0992000013", "rmendoza@monster.edu.ec", "0102030414", "empleado13.jpg"},
                {"E14", "Ortega", "Paula", "Gabriela", "1996-08-21", "Av. Loja 322", "0992000014", "portega@monster.edu.ec", "0102030415", "empleado14.jpg"},
                {"E15", "Arias", "Santiago", "Andres", "1989-12-11", "Calle Cuenca 88", "0992000015", "sarias@monster.edu.ec", "0102030416", "empleado15.jpg"},
                {"E16", "Navarro", "Camila", "Lucia", "1997-06-03", "Av. Amazonas 411", "0992000016", "cnavarro@monster.edu.ec", "0102030417", "empleado16.jpg"},
                {"E17", "Ibarra", "Nicolas", "Javier", "1992-09-16", "Calle Espejo 234", "0992000017", "nibarra@monster.edu.ec", "0102030418", "empleado17.jpg"},
                {"E18", "Reyes", "Andrea", "Carolina", "1995-10-29", "Av. Colon 590", "0992000018", "areyes@monster.edu.ec", "0102030419", "empleado18.jpg"},
                {"E19", "Vargas", "Mateo", "Sebastian", "1991-04-18", "Calle Rocafuerte 72", "0992000019", "mvargas@monster.edu.ec", "0102030420", "empleado19.jpg"},
                {"E20", "Santos", "Diana", "Valentina", "1993-07-07", "Av. Republica 800", "0992000020", "dsantos@monster.edu.ec", "0102030421", "empleado20.jpg"},
                {"E21", "Herrera", "Julian", "Emilio", "1988-11-23", "Calle Bolivar 19", "0992000021", "jherrera@monster.edu.ec", "0102030422", "empleado21.jpg"}
        };

        for (Object[] empleado : empleados) {
            jdbcTemplate.update("""
                    INSERT IGNORE INTO empleado
                    (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion,
                     Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
                    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NULL, NULL)
                    """, empleado);
        }
    }

    private void sembrarDepartamentos(JdbcTemplate jdbcTemplate) {
        jdbcTemplate.update("""
                INSERT INTO departamento
                (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, FechaInicioJefatura, CodigoEmpleadoJefe)
                VALUES ('D00', 'RRHH', 0, ?, 'E01')
                ON DUPLICATE KEY UPDATE
                    NombreDepartamento = VALUES(NombreDepartamento),
                    CodigoEmpleadoJefe = VALUES(CodigoEmpleadoJefe)
                """, LocalDate.now());

        Object[][] departamentos = {
                {"D01", "INVESTIGACION", 1, "E02"},
                {"D02", "DESARROLLO", 2, "E05"},
                {"D03", "SOPORTE", 3, "E03"},
                {"D04", "CALIDAD", 4, "E04"},
                {"D05", "INFRAESTRUCTURA", 5, "E06"},
                {"D06", "FINANZAS", 6, "E07"},
                {"D07", "MARKETING", 7, "E08"},
                {"D08", "VENTAS", 8, "E09"},
                {"D09", "OPERACIONES", 9, "E10"},
                {"D10", "LOGISTICA", 10, "E11"}
        };

        for (Object[] departamento : departamentos) {
            jdbcTemplate.update("""
                    INSERT INTO departamento
                    (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, FechaInicioJefatura, CodigoEmpleadoJefe)
                    VALUES (?, ?, ?, ?, ?)
                    ON DUPLICATE KEY UPDATE
                        NombreDepartamento = VALUES(NombreDepartamento),
                        NumeroDepartamento = VALUES(NumeroDepartamento),
                        CodigoEmpleadoJefe = VALUES(CodigoEmpleadoJefe)
                    """, departamento[0], departamento[1], departamento[2], LocalDate.now(), departamento[3]);
        }
    }

    private void sembrarCargos(JdbcTemplate jdbcTemplate) {
        jdbcTemplate.update("""
                INSERT INTO cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido)
                VALUES ('C00', 'Analista RRHH', 'D00', 0)
                ON DUPLICATE KEY UPDATE DescripcionCargo = VALUES(DescripcionCargo), CodigoDepartamento = VALUES(CodigoDepartamento)
                """);

        for (int i = 1; i <= 10; i++) {
            jdbcTemplate.update("""
                    INSERT INTO cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido)
                    VALUES (?, 'Jefe de Departamento', ?, 1)
                    ON DUPLICATE KEY UPDATE DescripcionCargo = VALUES(DescripcionCargo), CodigoDepartamento = VALUES(CodigoDepartamento), Preestablecido = 1
                    """, "C" + String.format("%02d", i), "D" + String.format("%02d", i));
        }

        int codigo = 0;
        for (int departamento = 1; departamento <= 10; departamento++) {
            String codigoDepartamento = "D" + String.format("%02d", departamento);
            for (String descripcionCargo : CARGOS_BASE) {
                jdbcTemplate.update("""
                        INSERT INTO cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido)
                        VALUES (?, ?, ?, 0)
                        ON DUPLICATE KEY UPDATE DescripcionCargo = VALUES(DescripcionCargo), CodigoDepartamento = VALUES(CodigoDepartamento)
                        """, "A" + String.format("%02d", codigo++), descripcionCargo, codigoDepartamento);
            }
        }
    }

    private void asignarCargosEmpleados(JdbcTemplate jdbcTemplate) {
        jdbcTemplate.update("""
                UPDATE empleado
                SET CodigoDepartamento = 'D00', CodigoCargo = 'C00'
                WHERE CodigoEmpleado = 'E01'
                """);

        String[] empleados = {
                "E02", "E03", "E04", "E05", "E06", "E07", "E08", "E09", "E10", "E11",
                "E12", "E13", "E14", "E15", "E16", "E17", "E18", "E19", "E20", "E21"
        };

        for (int i = 0; i < empleados.length; i++) {
            String codigoDepartamento = "D" + String.format("%02d", (i % 10) + 1);
            String codigoCargo = "A" + String.format("%02d", i % 100);
            jdbcTemplate.update("""
                    UPDATE empleado
                    SET CodigoDepartamento = ?, CodigoCargo = ?
                    WHERE CodigoEmpleado = ?
                    """, codigoDepartamento, codigoCargo, empleados[i]);
        }
    }

    private void sembrarFamiliares(JdbcTemplate jdbcTemplate) {
        Object[][] familiares = {
                {"F01", "Mateo", "Gomez", "2015-03-08", 11, "G01", "P03", "E01"},
                {"F02", "Lucia", "Gomez", "2018-09-14", 7, "G02", "P04", "E01"},
                {"F03", "Emilia", "Flores", "2016-01-19", 10, "G02", "P04", "E12"},
                {"F04", "Tomas", "Mendoza", "2013-05-25", 13, "G01", "P03", "E13"},
                {"F05", "Isabel", "Ortega", "1968-11-02", 57, "G02", "P02", "E14"},
                {"F06", "Martin", "Arias", "2019-02-17", 7, "G01", "P03", "E15"},
                {"F07", "Valeria", "Navarro", "2020-07-09", 5, "G02", "P04", "E16"},
                {"F08", "Gabriel", "Ibarra", "1965-04-13", 61, "G01", "P01", "E17"},
                {"F09", "Renata", "Reyes", "2014-12-01", 11, "G02", "P04", "E18"},
                {"F10", "Samuel", "Vargas", "2017-06-30", 8, "G01", "P03", "E19"},
                {"F11", "Elena", "Santos", "1970-08-18", 55, "G02", "P02", "E20"},
                {"F12", "Camilo", "Herrera", "2012-10-22", 13, "G01", "P03", "E21"}
        };

        for (Object[] familiar : familiares) {
            jdbcTemplate.update("""
                    INSERT INTO familiar
                    (CodigoFamiliar, Nombres, Apellidos, FechaNacimiento, Edad, CodigoGenero, CodigoParentesco, CodigoEmpleado)
                    VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                    ON DUPLICATE KEY UPDATE
                        Nombres = VALUES(Nombres),
                        Apellidos = VALUES(Apellidos),
                        Edad = VALUES(Edad),
                        CodigoEmpleado = VALUES(CodigoEmpleado)
                    """, familiar);
        }
    }
}
