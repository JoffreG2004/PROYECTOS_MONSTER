package edu.ec.monster.ORM_JAVA_GR02.modelo;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.MapsId;
import jakarta.persistence.Table;
import java.io.Serializable;
import java.time.LocalDate;

@Entity
@Table(name = "usuper")
public class UsuPer implements Serializable {

    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private UsuPerId id;

    @ManyToOne
    @MapsId("codigoUsuario")
    @JoinColumn(name = "CodigoUsuario")
    @JsonIgnore
    private Usuario usuario;

    @ManyToOne
    @MapsId("codigoPerfil")
    @JoinColumn(name = "CodigoPerfil")
    private Perfil perfil;

    @Column(name = "FechaAsignacion")
    private LocalDate fechaAsignacion;

    @Column(name = "FechaRetiro")
    private LocalDate fechaRetiro;

    public UsuPer() {
    }

    public UsuPerId getId() {
        return id;
    }

    public void setId(UsuPerId id) {
        this.id = id;
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }

    public Perfil getPerfil() {
        return perfil;
    }

    public void setPerfil(Perfil perfil) {
        this.perfil = perfil;
    }

    public LocalDate getFechaAsignacion() {
        return fechaAsignacion;
    }

    public void setFechaAsignacion(LocalDate fechaAsignacion) {
        this.fechaAsignacion = fechaAsignacion;
    }

    public LocalDate getFechaRetiro() {
        return fechaRetiro;
    }

    public void setFechaRetiro(LocalDate fechaRetiro) {
        this.fechaRetiro = fechaRetiro;
    }
}
