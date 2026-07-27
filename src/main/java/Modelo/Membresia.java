package Modelo;

import java.text.DecimalFormat;
import java.util.Date;

public class Membresia {

    private int idMembresia;
    private int idSocio;
    private int idPlan;
    private Date fechaInicio;
    private Date fechaFin;
    private DecimalFormat valorPagado;

    public Membresia() {
    }

    public Membresia(int idMembresia, int idSocio, int idPlan, Date fechaInicio, Date fechaFin, DecimalFormat valorPagado) {
        this.idMembresia = idMembresia;
        this.idSocio = idSocio;
        this.idPlan = idPlan;
        this.fechaInicio = fechaInicio;
        this.fechaFin = fechaFin;
        this.valorPagado = valorPagado;
    }

    public int getIdMembresia() {
        return idMembresia;
    }

    public void setIdMembresia(int idMembresia) {
        this.idMembresia = idMembresia;
    }

    public int getIdSocio() {
        return idSocio;
    }

    public void setIdSocio(int idSocio) {
        this.idSocio = idSocio;
    }

    public int getIdPlan() {
        return idPlan;
    }

    public void setIdPlan(int idPlan) {
        this.idPlan = idPlan;
    }

    public Date getFechaInicio() {
        return fechaInicio;
    }

    public void setFechaInicio(Date fechaInicio) {
        this.fechaInicio = fechaInicio;
    }

    public Date getFechaFin() {
        return fechaFin;
    }

    public void setFechaFin(Date fechaFin) {
        this.fechaFin = fechaFin;
    }

    public DecimalFormat getValorPagado() {
        return valorPagado;
    }

    public void setValorPagado(DecimalFormat valorPagado) {
        this.valorPagado = valorPagado;
    }

    @Override
    public String toString() {
        return "Membresia{" +
                "idMembresia=" + idMembresia +
                ", idSocio=" + idSocio +
                ", idPlan=" + idPlan +
                ", fechaInicio=" + fechaInicio +
                ", fechaFin=" + fechaFin +
                ", valorPagado=" + valorPagado +
                '}';
    }
}
