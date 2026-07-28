package Servicio;

import DAO.ReporteDAO;

import java.sql.SQLException;
import java.util.List;

public class ReporteService {

    private ReporteDAO dao = new ReporteDAO();

    public List<Object[]> listarMembresiasVigentes() throws SQLException {

        return dao.listarMembresiasVigentes();

    }

    public List<Object[]> listarIngresosHoy() throws SQLException {

        return dao.listarIngresosHoy();

    }

    public List<Object[]> listarSociosSinMembresia() throws SQLException {

        return dao.listarSociosSinMembresia();

    }

    public List<Object[]> listarPlanesMasVendidos() throws SQLException {

        return dao.listarPlanesMasVendidos();

    }

}