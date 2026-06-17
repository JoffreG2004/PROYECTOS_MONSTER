package edu.ec.monster.ORM_JAVA_GR02.modelo;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.io.Serializable;
import java.time.LocalDate;

@Entity
@Table(name = "departamento")
public class Departamento implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @Column(name = "CodigoDepartamento", length = 3)
    private String codigoDepartamento;

    @Column(name = "NombreDepartamento", length = 100)
    private String nombreDepartamento;

    @Column(name = "NumeroDepartamento")
    private Integer numeroDepartamento;

    @Column(name = "FechaInicioJefatura")
    private LocalDate fechaInicioJefatura;

    @Column(name = "CodigoEmpleadoJefe", length = 3)
    private String codigoEmpleadoJefe;

    public Departamento() {
    }

    public String getCodigoDepartamento() {
        return codigoDepartamento;
    }

    public void setCodigoDepartamento(String codigoDepartamento) {
        this.codigoDepartamento = codigoDepartamento;
    }

    public String getNombreDepartamento() {
        return nombreDepartamento;
    }

    public void setNombreDepartamento(String nombreDepartamento) {
        this.nombreDepartamento = nombreDepartamento;
    }

    public Integer getNumeroDepartamento() {
        return numeroDepartamento;
    }

    public void setNumeroDepartamento(Integer numeroDepartamento) {
        this.numeroDepartamento = numeroDepartamento;
    }

    public LocalDate getFechaInicioJefatura() {
        return fechaInicioJefatura;
    }

    public void setFechaInicioJefatura(LocalDate fechaInicioJefatura) {
        this.fechaInicioJefatura = fechaInicioJefatura;
    }

    public String getCodigoEmpleadoJefe() {
        return codigoEmpleadoJefe;
    }

    public void setCodigoEmpleadoJefe(String codigoEmpleadoJefe) {
        this.codigoEmpleadoJefe = codigoEmpleadoJefe;
    }
}
