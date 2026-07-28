package DAO;

import Modelo.Membresia;
import Modelo.Plan;
import Modelo.Socio;
import Util.Conexion;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MembresiaDAO {
    public void insertar(Membresia membresia) throws SQLException {

        String sql = """
            INSERT INTO membresia
            (id_Socio, id_Plan, fecha_inicio, fecha_fin, valor_pagado)
            VALUES (?,?,?,?,?)
            """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, membresia.getSocio().getIdSocio());

            ps.setInt(2, membresia.getPlan().getIdPlan());

            ps.setDate(3, Date.valueOf(membresia.getFechaInicio()));

            ps.setDate(4, Date.valueOf(membresia.getFechaFin()));

            ps.setBigDecimal(5, membresia.getValorPagado());

            ps.executeUpdate();

        }

    }

    public List<Membresia> listar() throws SQLException {

        List<Membresia> lista = new ArrayList<>();

        String sql = """
            SELECT

            m.id_membresia,
            m.fecha_inicio,
            m.fecha_fin,
            m.valor_pagado,

            s.id_socio,
            s.nombres,
            s.apellidos,

            p.id_plan,
            p.nombre

            FROM membresia m

            INNER JOIN socio s
                ON m.id_Socio = s.id_socio

            INNER JOIN [plan] p
                ON m.id_Plan = p.id_plan
            """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Socio socio = new Socio();

                socio.setIdSocio(rs.getInt("id_socio"));
                socio.setNombres(rs.getString("nombres"));
                socio.setApellidos(rs.getString("apellidos"));

                Plan plan = new Plan();

                plan.setIdPlan(rs.getInt("id_plan"));
                plan.setNombre(rs.getString("nombre"));

                Membresia membresia = new Membresia();

                membresia.setIdMembresia(rs.getInt("id_membresia"));

                membresia.setSocio(socio);

                membresia.setPlan(plan);

                membresia.setFechaInicio(
                        rs.getDate("fecha_inicio").toLocalDate());

                membresia.setFechaFin(
                        rs.getDate("fecha_fin").toLocalDate());

                membresia.setValorPagado(
                        rs.getBigDecimal("valor_pagado"));

                long dias = java.time.temporal.ChronoUnit.DAYS.between(
                        java.time.LocalDate.now(),
                        membresia.getFechaFin());

                membresia.setDiasRestantes(dias);

                lista.add(membresia);

            }

        }

        return lista;

    }

    public Membresia buscarPorId(int idMembresia) throws SQLException {

        String sql = """
            SELECT

            m.id_membresia,
            m.fecha_inicio,
            m.fecha_fin,
            m.valor_pagado,

            s.id_socio,
            s.nombres,
            s.apellidos,

            p.id_plan,
            p.nombre

            FROM membresia m

            INNER JOIN socio s
                ON m.id_Socio = s.id_socio

            INNER JOIN [plan] p
                ON m.id_Plan = p.id_plan

            WHERE m.id_membresia = ?
            """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idMembresia);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Socio socio = new Socio();

                    socio.setIdSocio(rs.getInt("id_socio"));
                    socio.setNombres(rs.getString("nombres"));
                    socio.setApellidos(rs.getString("apellidos"));

                    Plan plan = new Plan();

                    plan.setIdPlan(rs.getInt("id_plan"));
                    plan.setNombre(rs.getString("nombre"));

                    Membresia membresia = new Membresia();

                    membresia.setIdMembresia(rs.getInt("id_membresia"));
                    membresia.setSocio(socio);
                    membresia.setPlan(plan);

                    membresia.setFechaInicio(
                            rs.getDate("fecha_inicio").toLocalDate());

                    membresia.setFechaFin(
                            rs.getDate("fecha_fin").toLocalDate());

                    membresia.setValorPagado(
                            rs.getBigDecimal("valor_pagado"));

                    return membresia;

                }

            }

        }

        return null;

    }

    public void actualizar(Membresia membresia) throws SQLException {

        String sql = """
            UPDATE membresia

            SET

            id_Socio=?,
            id_Plan=?,
            fecha_inicio=?,
            fecha_fin=?,
            valor_pagado=?

            WHERE id_membresia=?
            """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, membresia.getSocio().getIdSocio());

            ps.setInt(2, membresia.getPlan().getIdPlan());

            ps.setDate(3, Date.valueOf(membresia.getFechaInicio()));

            ps.setDate(4, Date.valueOf(membresia.getFechaFin()));

            ps.setBigDecimal(5, membresia.getValorPagado());

            ps.setInt(6, membresia.getIdMembresia());

            ps.executeUpdate();

        }

    }

    public void eliminar(int id) throws SQLException {

        String sql = "DELETE FROM membresia WHERE id_membresia=?";

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            ps.executeUpdate();

        }

    }

    public boolean socioTieneMembresiaActiva(int idSocio) throws SQLException {

        String sql = """
            SELECT 1

            FROM membresia

            WHERE id_Socio = ?

            AND fecha_fin >= CAST(GETDATE() AS DATE)
            """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idSocio);

            try (ResultSet rs = ps.executeQuery()) {

                return rs.next();

            }

        }

    }

    public java.time.LocalDate obtenerUltimaFechaFin(int idSocio) throws SQLException {

        String sql = """
        SELECT MAX(fecha_fin) AS ultima_fecha
        FROM membresia
        WHERE id_Socio = ?
        """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idSocio);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Date fecha = rs.getDate("ultima_fecha");

                    if (fecha != null) {

                        return fecha.toLocalDate();

                    }

                }

            }

        }

        return null;

    }
}