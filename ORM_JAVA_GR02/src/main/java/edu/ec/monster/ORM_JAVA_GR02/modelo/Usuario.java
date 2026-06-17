package edu.ec.monster.ORM_JAVA_GR02.modelo;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import java.io.Serializable;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "usuario")
public class Usuario implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @Column(name = "CodigoUsuario", length = 20)
    private String codigoUsuario;

    @Column(name = "Password", length = 255)
    @JsonProperty(access = JsonProperty.Access.WRITE_ONLY)
    private String password;

    @Column(name = "FechaCreacion")
    private LocalDate fechaCreacion;

    @Column(name = "FechaModificacion")
    private LocalDate fechaModificacion;

    @Column(name = "PieFirma", length = 100)
    private String pieFirma;

    @Column(name = "CorreoRecuperacion", length = 100)
    private String correoRecuperacion;

    @ManyToOne
    @JoinColumn(name = "CodigoEmpleado")
    private Empleado empleado;

    @ManyToOne
    @JoinColumn(name = "CodigoEstado")
    private Estado estado;

    @OneToMany(mappedBy = "usuario")
    private List<UsuPer> perfiles = new ArrayList<>();

    public Usuario() {
    }

    public String getCodigoUsuario() {
        return codigoUsuario;
    }

    public void setCodigoUsuario(String codigoUsuario) {
        this.codigoUsuario = codigoUsuario;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public LocalDate getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(LocalDate fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    public LocalDate getFechaModificacion() {
        return fechaModificacion;
    }

    public void setFechaModificacion(LocalDate fechaModificacion) {
        this.fechaModificacion = fechaModificacion;
    }

    public String getPieFirma() {
        return pieFirma;
    }

    public void setPieFirma(String pieFirma) {
        this.pieFirma = pieFirma;
    }

    public String getCorreoRecuperacion() {
        return correoRecuperacion;
    }

    public void setCorreoRecuperacion(String correoRecuperacion) {
        this.correoRecuperacion = correoRecuperacion;
    }

    public Empleado getEmpleado() {
        return empleado;
    }

    public void setEmpleado(Empleado empleado) {
        this.empleado = empleado;
    }

    public Estado getEstado() {
        return estado;
    }

    public void setEstado(Estado estado) {
        this.estado = estado;
    }

    public List<UsuPer> getPerfiles() {
        return perfiles;
    }

    public void setPerfiles(List<UsuPer> perfiles) {
        this.perfiles = perfiles;
    }
}
