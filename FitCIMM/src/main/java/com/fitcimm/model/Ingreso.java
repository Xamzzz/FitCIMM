package com.fitcimm.model;

import java.time.LocalDate;
import java.time.LocalTime;

public class Ingreso {
    private int idIngreso;
    private int idSocio;
    private LocalDate fechaIngreso;
    private LocalTime horaIngreso;
    
    // Objeto relacionado
    private Socio socio;

    public Ingreso() {
    }

    public int getIdIngreso() { return idIngreso; }
    public void setIdIngreso(int idIngreso) { this.idIngreso = idIngreso; }

    public int getIdSocio() { return idSocio; }
    public void setIdSocio(int idSocio) { this.idSocio = idSocio; }

    public LocalDate getFechaIngreso() { return fechaIngreso; }
    public void setFechaIngreso(LocalDate fechaIngreso) { this.fechaIngreso = fechaIngreso; }

    public LocalTime getHoraIngreso() { return horaIngreso; }
    public void setHoraIngreso(LocalTime horaIngreso) { this.horaIngreso = horaIngreso; }

    public Socio getSocio() { return socio; }
    public void setSocio(Socio socio) { this.socio = socio; }
}
