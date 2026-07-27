package Servicio;

import DAO.SocioDAO;
import Modelo.Socio;

import java.sql.SQLException;
import java.time.LocalDate;
import java.time.Period;
import java.util.List;

public class SocioService {

    private SocioDAO dao = new SocioDAO();

    public void registrar(Socio socio) throws Exception {

        // RN-01
        if (dao.existeDocumento(socio.getDocumento())) {
            throw new Exception("Ya existe un socio con ese documento.");
        }

        // RN-09
        int edad = Period.between(
                socio.getFechaNacimiento(),
                LocalDate.now()
        ).getYears();

        if (edad < 15) {
            throw new Exception("El socio debe ser mayor de 15 años.");
        }

        dao.insertar(socio);

    }

    public List<Socio> listar() throws SQLException {

        return dao.listar();

    }

    public Socio buscarPorId(int id) throws SQLException {

        return dao.buscarPorId(id);

    }

    public void actualizar(Socio socio) throws Exception {

        int edad = Period.between(
                socio.getFechaNacimiento(),
                LocalDate.now()
        ).getYears();

        if (edad < 15) {
            throw new Exception("El socio debe ser mayor de 15 años.");
        }

        dao.actualizar(socio);

    }

    public void inactivar(int id) throws SQLException {

        dao.inactivar(id);

    }
}
