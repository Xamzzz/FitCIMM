package Servicio;

import DAO.PlanDAO;
import Modelo.Plan;

import java.sql.SQLException;
import java.util.List;

public class PlanService {

    private PlanDAO dao = new PlanDAO();

    public void registrar(Plan plan) throws Exception {

        // Validar nombre único
        if (dao.existeNombre(plan.getNombre())) {
            throw new Exception("Ya existe un plan con ese nombre.");
        }

        // Validar duración
        if (plan.getDuracionDias() < 1 || plan.getDuracionDias() > 365) {
            throw new Exception("La duración debe estar entre 1 y 365 días.");
        }

        // Validar valor
        if (plan.getValor().doubleValue() <= 0) {
            throw new Exception("El valor del plan debe ser mayor que cero.");
        }

        dao.insertar(plan);

    }

    public List<Plan> listar() throws SQLException {

        return dao.listar();

    }

    public Plan buscarPorId(int id) throws SQLException {

        return dao.buscarPorId(id);

    }

    public void actualizar(Plan plan) throws Exception {

        // Validar duración
        if (plan.getDuracionDias() < 1 || plan.getDuracionDias() > 365) {
            throw new Exception("La duración debe estar entre 1 y 365 días.");
        }

        // Validar valor
        if (plan.getValor().doubleValue() <= 0) {
            throw new Exception("El valor del plan debe ser mayor que cero.");
        }

        dao.actualizar(plan);

    }

    public void inactivar(int id) throws SQLException {

        dao.inactivar(id);

    }

}