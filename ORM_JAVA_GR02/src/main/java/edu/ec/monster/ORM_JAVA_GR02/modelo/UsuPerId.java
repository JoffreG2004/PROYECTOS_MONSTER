package edu.ec.monster.ORM_JAVA_GR02.modelo;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import java.io.Serializable;
import java.util.Objects;

@Embeddable
public class UsuPerId implements Serializable {

    private static final long serialVersionUID = 1L;

    @Column(name = "CodigoUsuario", length = 20)
    private String codigoUsuario;

    @Column(name = "CodigoPerfil", length = 8)
    private String codigoPerfil;

    public UsuPerId() {
    }

    public UsuPerId(String codigoUsuario, String codigoPerfil) {
        this.codigoUsuario = codigoUsuario;
        this.codigoPerfil = codigoPerfil;
    }

    public String getCodigoUsuario() {
        return codigoUsuario;
    }

    public void setCodigoUsuario(String codigoUsuario) {
        this.codigoUsuario = codigoUsuario;
    }

    public String getCodigoPerfil() {
        return codigoPerfil;
    }

    public void setCodigoPerfil(String codigoPerfil) {
        this.codigoPerfil = codigoPerfil;
    }

    @Override
    public int hashCode() {
        return Objects.hash(codigoUsuario, codigoPerfil);
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof UsuPerId)) {
            return false;
        }
        UsuPerId other = (UsuPerId) obj;
        return Objects.equals(codigoUsuario, other.codigoUsuario)
                && Objects.equals(codigoPerfil, other.codigoPerfil);
    }
}
