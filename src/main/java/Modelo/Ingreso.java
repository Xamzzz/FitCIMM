package Modelo;

import java.sql.Time;
import java.util.Date;

public class Ingreso {

    private int idIngreso;
    private Socio socio;
    private Date fechaIngreso;
    private Time horaIngreso;

    public Ingreso() {
    }

    public int getIdIngreso() {
        return idIngreso;
    }

    public void setIdIngreso(int idIngreso) {
        this.idIngreso = idIngreso;
    }

    public Socio getSocio() {
        return socio;
    }

    public void setSocio(Socio socio) {
        this.socio = socio;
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
                ", socio=" + socio +
                ", fechaIngreso=" + fechaIngreso +
                ", horaIngreso=" + horaIngreso +
                '}';
    }
}