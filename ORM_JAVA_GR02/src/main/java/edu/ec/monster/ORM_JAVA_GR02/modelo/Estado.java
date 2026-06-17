package edu.ec.monster.ORM_JAVA_GR02.modelo;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.io.Serializable;

@Entity
@Table(name = "estado")
public class Estado implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @Column(name = "CodigoEstado", length = 1)
    private String codigoEstado;

    @Column(name = "DescripcionEstado", length = 50)
    private String descripcionEstado;

    public Estado() {
    }

    public Estado(String codigoEstado, String descripcionEstado) {
        this.codigoEstado = codigoEstado;
        this.descripcionEstado = descripcionEstado;
    }

    public String getCodigoEstado() {
        return codigoEstado;
    }

    public void setCodigoEstado(String codigoEstado) {
        this.codigoEstado = codigoEstado;
    }

    public String getDescripcionEstado() {
        return descripcionEstado;
    }

    public void setDescripcionEstado(String descripcionEstado) {
        this.descripcionEstado = descripcionEstado;
    }
}
