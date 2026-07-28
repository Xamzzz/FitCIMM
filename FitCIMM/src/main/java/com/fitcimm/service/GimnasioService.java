package com.fitcimm.service;

import com.fitcimm.dao.*;
import com.fitcimm.model.*;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.temporal.ChronoUnit;
import java.util.List;

public class GimnasioService {
    private SocioDAO socioDAO = new SocioDAO();
    private PlanDAO planDAO = new PlanDAO();
    private MembresiaDAO membresiaDAO = new MembresiaDAO();
    private IngresoDAO ingresoDAO = new IngresoDAO();

    // ---------------------- SOCIOS ----------------------

    public void registrarSocio(Socio socio) throws Exception {
        // RN-09: El socio debe ser mayor de 15 años a la fecha de registro
        if (ChronoUnit.YEARS.between(socio.getFechaNacimiento(), LocalDate.now()) < 15) {
            throw new Exception("El socio debe ser mayor de 15 años.");
        }
        
        // RN-01: El número de documento del socio es único
        if (socioDAO.findByDocumento(socio.getDocumento()) != null) {
            throw new Exception("Ya existe un socio con ese documento.");
        }
        
        socio.setActivo(true);
        if (!socioDAO.insert(socio)) {
            throw new Exception("Error al registrar el socio.");
        }
    }
    
    public void actualizarSocio(Socio socio) throws Exception {
        Socio existente = socioDAO.findById(socio.getIdSocio());
        if (existente == null) {
            throw new Exception("Socio no encontrado.");
        }
        // Validar si cambió documento que no exista
        if (!existente.getDocumento().equals(socio.getDocumento()) && 
            socioDAO.findByDocumento(socio.getDocumento()) != null) {
            throw new Exception("Ya existe otro socio con ese documento.");
        }
        
        socioDAO.update(socio);
    }
    
    public void inactivarSocio(int idSocio) throws Exception {
        Socio socio = socioDAO.findById(idSocio);
        if (socio != null) {
            socio.setActivo(false);
            socioDAO.update(socio);
        }
    }

    public List<Socio> listarSocios() {
        return socioDAO.findAll();
    }
    
    public Socio buscarSocioPorDocumento(String documento) {
        return socioDAO.findByDocumento(documento);
    }
    
    public Socio buscarSocioPorId(int idSocio) {
        return socioDAO.findById(idSocio);
    }

    // ---------------------- PLANES ----------------------

    public void registrarPlan(Plan plan) throws Exception {
        // RN-07: El valor del plan debe ser mayor que cero y la duración debe estar entre 1 y 365 días.
        if (plan.getValor() == null || plan.getValor().doubleValue() <= 0) {
            throw new Exception("El valor del plan debe ser mayor a cero.");
        }
        if (plan.getDuracionDias() < 1 || plan.getDuracionDias() > 365) {
            throw new Exception("La duración del plan debe estar entre 1 y 365 días.");
        }
        
        plan.setActivo(true);
        if (!planDAO.insert(plan)) {
            throw new Exception("Error al registrar el plan.");
        }
    }

    public void actualizarPlan(Plan plan) throws Exception {
        if (plan.getValor() == null || plan.getValor().doubleValue() <= 0) {
            throw new Exception("El valor del plan debe ser mayor a cero.");
        }
        if (plan.getDuracionDias() < 1 || plan.getDuracionDias() > 365) {
            throw new Exception("La duración del plan debe estar entre 1 y 365 días.");
        }
        planDAO.update(plan);
    }
    
    public void inactivarPlan(int idPlan) throws Exception {
        // RN-08: Un plan que tenga membresías asociadas no se puede eliminar; únicamente se puede inactivar.
        Plan plan = planDAO.findById(idPlan);
        if (plan != null) {
            // Asumimos borrado lógico siempre, no DELETE físico (RN-10).
            plan.setActivo(false);
            planDAO.update(plan);
        }
    }

    public List<Plan> listarPlanes() {
        return planDAO.findAll();
    }
    
    public Plan buscarPlanPorId(int idPlan) {
        return planDAO.findById(idPlan);
    }

    // ---------------------- MEMBRESÍAS ----------------------

    public void venderMembresia(int idSocio, int idPlan) throws Exception {
        Socio socio = socioDAO.findById(idSocio);
        if (socio == null || !socio.isActivo()) {
            throw new Exception("El socio no existe o está inactivo.");
        }
        
        Plan plan = planDAO.findById(idPlan);
        if (plan == null || !plan.isActivo()) {
            throw new Exception("El plan no existe o está inactivo.");
        }
        
        LocalDate fechaInicio = LocalDate.now();
        
        // RN-03: Si compra una nueva estando vigente, la nueva inicia el día siguiente al vencimiento de la actual.
        Membresia membresiaActiva = membresiaDAO.findActiveBySocio(idSocio);
        if (membresiaActiva != null) {
            LocalDate fechaFinActual = membresiaActiva.getFechaFin();
            if (!fechaFinActual.isBefore(LocalDate.now())) {
                fechaInicio = fechaFinActual.plusDays(1);
            }
        }
        
        // RN-02: La fecha de fin se calcula como fecha de inicio + duración en días
        LocalDate fechaFin = fechaInicio.plusDays(plan.getDuracionDias());
        
        Membresia nueva = new Membresia();
        nueva.setIdSocio(idSocio);
        nueva.setIdPlan(idPlan);
        nueva.setFechaInicio(fechaInicio);
        nueva.setFechaFin(fechaFin);
        nueva.setValorPagado(plan.getValor());
        
        if (!membresiaDAO.insert(nueva)) {
            throw new Exception("Error al registrar la membresía.");
        }
    }
    
    public void calcularEstadoMembresia(Membresia membresia) {
        // RN-04: VIGENTE (> 5 días), POR VENCER (<= 5 días), VENCIDA (fecha fin ya pasó).
        LocalDate hoy = LocalDate.now();
        if (membresia.getFechaFin().isBefore(hoy)) {
            membresia.setEstado("VENCIDA");
        } else {
            long diasRestantes = ChronoUnit.DAYS.between(hoy, membresia.getFechaFin());
            if (diasRestantes <= 5) {
                membresia.setEstado("POR VENCER");
            } else {
                membresia.setEstado("VIGENTE");
            }
        }
    }
    
    public List<Membresia> listarMembresiasSocio(int idSocio) {
        List<Membresia> membresias = membresiaDAO.findBySocio(idSocio);
        for (Membresia m : membresias) {
            calcularEstadoMembresia(m);
        }
        return membresias;
    }
    
    public Membresia obtenerMembresiaActual(int idSocio) {
        Membresia m = membresiaDAO.findActiveBySocio(idSocio);
        if (m != null) {
            calcularEstadoMembresia(m);
        }
        return m;
    }

    // ---------------------- INGRESOS ----------------------

    public void registrarIngreso(String documento) throws Exception {
        Socio socio = socioDAO.findByDocumento(documento);
        if (socio == null) {
            throw new Exception("Socio no encontrado.");
        }
        
        // RN-05: Socio con membresía VENCIDA o inactivo no puede registrar ingreso.
        if (!socio.isActivo()) {
            throw new Exception("El socio se encuentra inactivo.");
        }
        
        Membresia m = obtenerMembresiaActual(socio.getIdSocio());
        if (m == null || "VENCIDA".equals(m.getEstado())) {
            throw new Exception("El socio no tiene membresía vigente.");
        }
        
        // RN-06: Solo se permite un ingreso por socio por día.
        LocalDate hoy = LocalDate.now();
        if (ingresoDAO.checkIngresoHoy(socio.getIdSocio(), hoy)) {
            throw new Exception("El socio ya registró un ingreso el día de hoy.");
        }
        
        Ingreso ingreso = new Ingreso();
        ingreso.setIdSocio(socio.getIdSocio());
        ingreso.setFechaIngreso(hoy);
        ingreso.setHoraIngreso(LocalTime.now());
        
        if (!ingresoDAO.insert(ingreso)) {
            throw new Exception("Error al registrar el ingreso.");
        }
    }
}
