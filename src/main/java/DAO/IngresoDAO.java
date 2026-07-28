package DAO;

import Modelo.Ingreso;
import Modelo.Socio;
import Util.Conexion;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class IngresoDAO {

    public void insertar(Ingreso ingreso) throws SQLException {

        String sql = """
            INSERT INTO ingreso
            (id_Socio, fecha_ingreso, hora_ingreso)
            VALUES (?,?,?)
            """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, ingreso.getSocio().getIdSocio());

            ps.setDate(2,
                    new java.sql.Date(
                            ingreso.getFechaIngreso().getTime()));

            ps.setTime(3, ingreso.getHoraIngreso());

            ps.executeUpdate();

        }

    }

    public List<Ingreso> listar() throws SQLException {

        List<Ingreso> lista = new ArrayList<>();

        String sql = """
            SELECT

            i.id_ingreso,
            i.fecha_ingreso,
            i.hora_ingreso,

            s.id_socio,
            s.nombres,
            s.apellidos

            FROM ingreso i

            INNER JOIN socio s
                ON i.id_Socio = s.id_socio
            """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Socio socio = new Socio();

                socio.setIdSocio(
                        rs.getInt("id_socio"));

                socio.setNombres(
                        rs.getString("nombres"));

                socio.setApellidos(
                        rs.getString("apellidos"));

                Ingreso ingreso = new Ingreso();

                ingreso.setIdIngreso(
                        rs.getInt("id_ingreso"));

                ingreso.setSocio(socio);

                ingreso.setFechaIngreso(
                        rs.getDate("fecha_ingreso"));

                ingreso.setHoraIngreso(
                        rs.getTime("hora_ingreso"));

                lista.add(ingreso);

            }

        }

        return lista;

    }

    public boolean existeIngresoHoy(int idSocio) throws SQLException {

        String sql = """
            SELECT 1
            FROM ingreso
            WHERE id_Socio = ?
            AND fecha_ingreso = CAST(GETDATE() AS DATE)
            """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idSocio);

            try (ResultSet rs = ps.executeQuery()) {

                return rs.next();

            }

        }

    }
}