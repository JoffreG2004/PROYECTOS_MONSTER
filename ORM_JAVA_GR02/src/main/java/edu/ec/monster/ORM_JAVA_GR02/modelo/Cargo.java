package edu.ec.monster.ORM_JAVA_GR02.modelo;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.io.Serializable;

@Entity
@Table(name = "cargo")
public class Cargo implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @Column(name = "CodigoCargo", length = 3)
    private String codigoCargo;

    @Column(name = "DescripcionCargo", length = 100)
    private String descripcionCargo;

    @Column(name = "CodigoDepartamento", length = 3)
    private String codigoDepartamento;

    @Column(name = "Preestablecido")
    private Boolean preestablecido;

    public Cargo() {
    }

    public String getCodigoCargo() {
        return codigoCargo;
    }

    public void setCodigoCargo(String codigoCargo) {
        this.codigoCargo = codigoCargo;
    }

    public String getDescripcionCargo() {
        return descripcionCargo;
    }

    public void setDescripcionCargo(String descripcionCargo) {
        this.descripcionCargo = descripcionCargo;
    }

    public String getCodigoDepartamento() {
        return codigoDepartamento;
    }

    public void setCodigoDepartamento(String codigoDepartamento) {
        this.codigoDepartamento = codigoDepartamento;
    }

    public Boolean getPreestablecido() {
        return preestablecido;
    }

    public void setPreestablecido(Boolean preestablecido) {
        this.preestablecido = preestablecido;
    }
}
