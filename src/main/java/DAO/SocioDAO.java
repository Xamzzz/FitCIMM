package DAO;
import Modelo.Socio;
import Util.Conexion;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SocioDAO {

    public void insertar(Socio s)
    {
        System.out.println(Conexion.obtener());
        String sql = "INSERT INTO  socio (documento, nombres, apellidos,"
                +"telefono, correo,fecha_nacimiento, activo) "
                +"VALUES (?,?,?,?,?,?,1)";

        try (Connection conn = Conexion.obtener();
             PreparedStatement ps = conn.prepareStatement(sql)){
            ps.setString(1, s.getDocumento());
            ps.setString(2, s.getNombres());
            ps.setString(3, s.getApellidos());
            ps.setString(4, s.getTelefono());
            ps.setString(5, s.getCorreo());
            ps.setDate(6, Date.valueOf(s.getFechaNacimiento()));

            System.out.println("Antes del executeUpdate");

           ps.executeUpdate();



        }
        catch (SQLException n){
            System.out.println("Error al insertar el socio");
        }
    }

    public List<Socio> listar() throws SQLException {

        List<Socio> lista = new ArrayList<>();

        String sql = "SELECT * FROM socio";

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Socio socio = new Socio();

                socio.setIdSocio(rs.getInt("id_socio"));
                socio.setDocumento(rs.getString("documento"));
                socio.setNombres(rs.getString("nombres"));
                socio.setApellidos(rs.getString("apellidos"));
                socio.setTelefono(rs.getString("telefono"));
                socio.setCorreo(rs.getString("correo"));
                socio.setFechaNacimiento(rs.getDate("fecha_nacimiento").toLocalDate());
                socio.setActivo(rs.getBoolean("activo"));

                lista.add(socio);

            }

        }

        return lista;

    }

    public Socio buscarPorId(int idSocio) throws SQLException {

        String sql = "SELECT * FROM socio WHERE id_socio = ?";

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idSocio);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Socio socio = new Socio();

                    socio.setIdSocio(rs.getInt("id_socio"));
                    socio.setDocumento(rs.getString("documento"));
                    socio.setNombres(rs.getString("nombres"));
                    socio.setApellidos(rs.getString("apellidos"));
                    socio.setTelefono(rs.getString("telefono"));
                    socio.setCorreo(rs.getString("correo"));
                    socio.setFechaNacimiento(
                            rs.getDate("fecha_nacimiento").toLocalDate());

                    socio.setActivo(rs.getBoolean("activo"));

                    return socio;

                }

            }

        }

        return null;

    }

    public void actualizar(Socio socio) throws SQLException {

        String sql = """
            UPDATE socio
            SET documento=?,
                nombres=?,
                apellidos=?,
                telefono=?,
                correo=?,
                fecha_nacimiento=?,
                activo=?
            WHERE id_socio=?
            """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, socio.getDocumento());
            ps.setString(2, socio.getNombres());
            ps.setString(3, socio.getApellidos());
            ps.setString(4, socio.getTelefono());
            ps.setString(5, socio.getCorreo());
            ps.setDate(6, java.sql.Date.valueOf(socio.getFechaNacimiento()));
            ps.setBoolean(7, socio.isActivo());
            ps.setInt(8, socio.getIdSocio());

            ps.executeUpdate();

        }

    }

    public void inactivar(int idSocio) throws SQLException {

        String sql = "UPDATE socio SET activo = false WHERE id_socio = ?";

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idSocio);

            ps.executeUpdate();

        }

    }

    public boolean existeDocumento(String documento) throws SQLException {

        String sql = "SELECT 1 FROM socio WHERE documento = ?";

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, documento);

            try (ResultSet rs = ps.executeQuery()) {

                return rs.next();

            }

        }

    }
}
