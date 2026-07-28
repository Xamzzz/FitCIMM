package Servicio;

import DAO.IngresoDAO;
import DAO.MembresiaDAO;
import Modelo.Ingreso;

import java.sql.SQLException;
import java.sql.Time;
import java.util.Date;
import java.util.List;

public class IngresoService {

    private IngresoDAO dao = new IngresoDAO();
    private MembresiaDAO membresiaDAO = new MembresiaDAO();

    public void registrar(Ingreso ingreso) throws Exception {

        // RN-05
        if (!membresiaDAO.socioTieneMembresiaActiva(
                ingreso.getSocio().getIdSocio())) {

            throw new Exception(
                    "El socio no tiene una membresía vigente.");

        }

        // RN-06
        if (dao.existeIngresoHoy(
                ingreso.getSocio().getIdSocio())) {

            throw new Exception(
                    "El socio ya registró un ingreso el día de hoy.");

        }

        // Fecha actual
        ingreso.setFechaIngreso(new Date());

        // Hora actual
        ingreso.setHoraIngreso(
                new Time(System.currentTimeMillis()));

        dao.insertar(ingreso);

    }

    public List<Ingreso> listar() throws SQLException {

        return dao.listar();

    }

}