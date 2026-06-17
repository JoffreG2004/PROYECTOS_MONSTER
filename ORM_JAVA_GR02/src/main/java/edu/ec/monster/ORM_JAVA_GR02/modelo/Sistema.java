package edu.ec.monster.ORM_JAVA_GR02.modelo;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "sistema")
public class Sistema implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @Column(name = "CodigoSistema", length = 1)
    private String codigoSistema;

    @Column(name = "DescripcionSistema", length = 50)
    private String descripcionSistema;

    @OneToMany(mappedBy = "sistema")
    @JsonIgnore
    private List<Opcion> opciones = new ArrayList<>();

    public Sistema() {
    }

    public String getCodigoSistema() {
        return codigoSistema;
    }

    public void setCodigoSistema(String codigoSistema) {
        this.codigoSistema = codigoSistema;
    }

    public String getDescripcionSistema() {
        return descripcionSistema;
    }

    public void setDescripcionSistema(String descripcionSistema) {
        this.descripcionSistema = descripcionSistema;
    }

    public List<Opcion> getOpciones() {
        return opciones;
    }

    public void setOpciones(List<Opcion> opciones) {
        this.opciones = opciones;
    }
}
