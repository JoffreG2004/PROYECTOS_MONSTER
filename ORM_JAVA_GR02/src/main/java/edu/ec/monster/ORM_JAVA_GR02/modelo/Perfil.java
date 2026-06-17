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
@Table(name = "perfil")
public class Perfil implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @Column(name = "CodigoPerfil", length = 8)
    private String codigoPerfil;

    @Column(name = "DescripcionPerfil", length = 100)
    private String descripcionPerfil;

    @Column(name = "Observaciones", length = 5000)
    private String observaciones;

    @OneToMany(mappedBy = "perfil")
    @JsonIgnore
    private List<UsuPer> usuarios = new ArrayList<>();

    @OneToMany(mappedBy = "perfil")
    @JsonIgnore
    private List<OpcPer> opciones = new ArrayList<>();

    public Perfil() {
    }

    public String getCodigoPerfil() {
        return codigoPerfil;
    }

    public void setCodigoPerfil(String codigoPerfil) {
        this.codigoPerfil = codigoPerfil;
    }

    public String getDescripcionPerfil() {
        return descripcionPerfil;
    }

    public void setDescripcionPerfil(String descripcionPerfil) {
        this.descripcionPerfil = descripcionPerfil;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }

    public List<UsuPer> getUsuarios() {
        return usuarios;
    }

    public void setUsuarios(List<UsuPer> usuarios) {
        this.usuarios = usuarios;
    }

    public List<OpcPer> getOpciones() {
        return opciones;
    }

    public void setOpciones(List<OpcPer> opciones) {
        this.opciones = opciones;
    }
}
