package edu.ec.monster.ORM_JAVA_GR02.modelo;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import java.io.Serializable;
import java.util.Objects;

@Embeddable
public class OpcPerId implements Serializable {

    private static final long serialVersionUID = 1L;

    @Column(name = "CodigoOpcion", length = 3)
    private String codigoOpcion;

    @Column(name = "CodigoPerfil", length = 8)
    private String codigoPerfil;

    public OpcPerId() {
    }

    public OpcPerId(String codigoOpcion, String codigoPerfil) {
        this.codigoOpcion = codigoOpcion;
        this.codigoPerfil = codigoPerfil;
    }

    public String getCodigoOpcion() {
        return codigoOpcion;
    }

    public void setCodigoOpcion(String codigoOpcion) {
        this.codigoOpcion = codigoOpcion;
    }

    public String getCodigoPerfil() {
        return codigoPerfil;
    }

    public void setCodigoPerfil(String codigoPerfil) {
        this.codigoPerfil = codigoPerfil;
    }

    @Override
    public int hashCode() {
        return Objects.hash(codigoOpcion, codigoPerfil);
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof OpcPerId)) {
            return false;
        }
        OpcPerId other = (OpcPerId) obj;
        return Objects.equals(codigoOpcion, other.codigoOpcion)
                && Objects.equals(codigoPerfil, other.codigoPerfil);
    }
}
