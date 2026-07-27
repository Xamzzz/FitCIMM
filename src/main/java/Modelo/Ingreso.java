package Modelo;

import java.sql.Time;
import java.util.Date;

public class Ingreso {

    private int idIngreso;
    private int idSocio;
    private Date fechaIngreso;
    private Time horaIngreso;


    public int getIdIngreso() {
        return idIngreso;
    }

    public void setIdIngreso(int idIngreso) {
        this.idIngreso = idIngreso;
    }

    public int getIdSocio() {
        return idSocio;
    }

    public void setIdSocio(int idSocio) {
        this.idSocio = idSocio;
    }

    public Date getFechaIngreso() {
        return fechaIngreso;
    }

    public void setFechaIngreso(Date fechaIngreso) {
        this.fechaIngreso = fechaIngreso;
    }

    public Time getHoraIngreso() {
        return horaIngreso;
    }

    public void setHoraIngreso(Time horaIngreso) {
        this.horaIngreso = horaIngreso;
    }

    @Override
    public String toString() {
        return "Ingreso{" +
                "idIngreso=" + idIngreso +
                ", idSocio=" + idSocio +
                ", fechaIngreso=" + fechaIngreso +
                ", horaIngreso=" + horaIngreso +
                '}';
    }
}
