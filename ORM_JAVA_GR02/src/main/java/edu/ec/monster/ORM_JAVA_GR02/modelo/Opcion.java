package edu.ec.monster.ORM_JAVA_GR02.modelo;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "opcion")
public class Opcion implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @Column(name = "CodigoOpcion", length = 3)
    private String codigoOpcion;

    @Column(name = "DescripcionOpcion", length = 100)
    private String descripcionOpcion;

    @ManyToOne
    @JoinColumn(name = "CodigoSistema")
    private Sistema sistema;

    @OneToMany(mappedBy = "opcion")
    @JsonIgnore
    private List<OpcPer> perfiles = new ArrayList<>();

    public Opcion() {
    }

    public String getCodigoOpcion() {
        return codigoOpcion;
    }

    public void setCodigoOpcion(String codigoOpcion) {
        this.codigoOpcion = codigoOpcion;
    }

    public String getDescripcionOpcion() {
        return descripcionOpcion;
    }

    public void setDescripcionOpcion(String descripcionOpcion) {
        this.descripcionOpcion = descripcionOpcion;
    }

    public Sistema getSistema() {
        return sistema;
    }

    public void setSistema(Sistema sistema) {
        this.sistema = sistema;
    }

    public List<OpcPer> getPerfiles() {
        return perfiles;
    }

    public void setPerfiles(List<OpcPer> perfiles) {
        this.perfiles = perfiles;
    }
}
