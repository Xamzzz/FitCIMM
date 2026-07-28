package Servicio;

import DAO.MembresiaDAO;
import DAO.PlanDAO;
import Modelo.Membresia;
import Modelo.Plan;

import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;

public class MembresiaService {

    private MembresiaDAO dao = new MembresiaDAO();
    private PlanDAO planDAO = new PlanDAO();

    public void registrar(Membresia membresia) throws Exception {

        Plan plan = planDAO.buscarPorId(
                membresia.getPlan().getIdPlan());

        if (plan == null) {

            throw new Exception("El plan no existe.");

        }

        // Buscar la última fecha de finalización del socio
        LocalDate ultimaFecha =
                dao.obtenerUltimaFechaFin(
                        membresia.getSocio().getIdSocio());

        LocalDate fechaInicio;

        if (ultimaFecha == null) {

            // Primera membresía
            fechaInicio = LocalDate.now();

        } else {

            // La nueva inicia al día siguiente de la última
            fechaInicio = ultimaFecha.plusDays(1);

        }

        membresia.setFechaInicio(fechaInicio);

        membresia.setFechaFin(
                fechaInicio.plusDays(plan.getDuracionDias()));

        membresia.setValorPagado(plan.getValor());

        dao.insertar(membresia);

    }

    public List<Membresia> listar() throws SQLException {

        return dao.listar();

    }

    public Membresia buscarPorId(int id) throws SQLException {

        return dao.buscarPorId(id);

    }

    public void actualizar(Membresia membresia) throws Exception {

        Plan plan = planDAO.buscarPorId(
                membresia.getPlan().getIdPlan());

        if (plan == null) {

            throw new Exception("El plan no existe.");

        }

        membresia.setFechaFin(

                membresia.getFechaInicio()
                        .plusDays(plan.getDuracionDias())

        );

        membresia.setValorPagado(

                plan.getValor()

        );

        dao.actualizar(membresia);

    }

    public void eliminar(int id) throws SQLException {

        dao.eliminar(id);

    }

}