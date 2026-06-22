package edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.modelo;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.io.Serializable;
import java.util.Date;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;
import org.springframework.data.mongodb.core.mapping.Field;

/**
 * Documento de la coleccion "usuario" en MongoDB.
 * Los nombres de campo se mapean en PascalCase para coincidir EXACTAMENTE con
 * los documentos que escribe el proyecto .NET y los seeds (misma base Atlas).
 * El estado va embebido (CodigoEstado/DescripcionEstado), sin JOINs.
 */
@Document(collection = "usuario")
public class Usuario implements Serializable {

    private static final long serialVersionUID = 1L;

    // En Mongo el codigo de usuario es el _id del documento.
    @Id
    private String codigoUsuario;

    @Field("Password")
    @JsonProperty(access = JsonProperty.Access.WRITE_ONLY)
    private String password;

    @Field("CodigoEmpleado")
    private String codigoEmpleado;

    @Field("CodigoEstado")
    private String codigoEstado;

    @Field("DescripcionEstado")
    private String descripcionEstado;

    @Field("NombreEmpleado")
    private String nombreEmpleado;

    @Field("Foto")
    private String foto;

    @Field("FechaCreacion")
    private Date fechaCreacion;

    @Field("FechaModificacion")
    private Date fechaModificacion;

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

    public String getCodigoEmpleado() {
        return codigoEmpleado;
    }

    public void setCodigoEmpleado(String codigoEmpleado) {
        this.codigoEmpleado = codigoEmpleado;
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

    public String getNombreEmpleado() {
        return nombreEmpleado;
    }

    public void setNombreEmpleado(String nombreEmpleado) {
        this.nombreEmpleado = nombreEmpleado;
    }

    public String getFoto() {
        return foto;
    }

    public void setFoto(String foto) {
        this.foto = foto;
    }

    public Date getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(Date fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    public Date getFechaModificacion() {
        return fechaModificacion;
    }

    public void setFechaModificacion(Date fechaModificacion) {
        this.fechaModificacion = fechaModificacion;
    }
}
