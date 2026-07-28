package DAO;

import Util.Conexion;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReporteDAO {

    public List<Object[]> listarMembresiasVigentes() throws SQLException {

        List<Object[]> lista = new ArrayList<>();

        String sql = """
        SELECT
            s.documento,
            s.nombres,
            s.apellidos,
            p.nombre,
            m.fecha_inicio,
            m.fecha_fin,
            m.valor_pagado
        FROM membresia m
        INNER JOIN socio s
            ON m.id_Socio = s.id_socio
        INNER JOIN [plan] p
            ON m.id_Plan = p.id_plan
        WHERE m.fecha_fin >= CAST(GETDATE() AS DATE)
        ORDER BY s.nombres
        """;

        try(Connection con = Conexion.obtener();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()){

            while(rs.next()){

                lista.add(new Object[]{

                        rs.getString(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getString(4),
                        rs.getDate(5),
                        rs.getDate(6),
                        rs.getBigDecimal(7)

                });

            }

        }

        return lista;

    }

    public List<Object[]> listarIngresosHoy() throws SQLException {

        List<Object[]> lista = new ArrayList<>();

        String sql = """
        SELECT

        s.documento,
        s.nombres,
        s.apellidos,
        i.fecha_ingreso,
        i.hora_ingreso

        FROM ingreso i

        INNER JOIN socio s

        ON i.id_Socio=s.id_socio

        WHERE i.fecha_ingreso=
        CAST(GETDATE() AS DATE)

        ORDER BY i.hora_ingreso
        """;

        try(Connection con = Conexion.obtener();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()){

            while(rs.next()){

                lista.add(new Object[]{

                        rs.getString(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDate(4),
                        rs.getTime(5)

                });

            }

        }

        return lista;

    }

    public List<Object[]> listarSociosSinMembresia() throws SQLException {

        List<Object[]> lista = new ArrayList<>();

        String sql = """
        SELECT

        s.documento,
        s.nombres,
        s.apellidos

        FROM socio s

        WHERE NOT EXISTS(

        SELECT *

        FROM membresia m

        WHERE

        m.id_Socio=s.id_socio

        AND

        m.fecha_fin>=CAST(GETDATE() AS DATE)

        )

        AND s.activo=1
        """;

        try(Connection con = Conexion.obtener();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()){

            while(rs.next()){

                lista.add(new Object[]{

                        rs.getString(1),
                        rs.getString(2),
                        rs.getString(3)

                });

            }

        }

        return lista;

    }

    public List<Object[]> listarPlanesMasVendidos() throws SQLException {

        List<Object[]> lista = new ArrayList<>();

        String sql = """
        SELECT

        p.nombre,

        COUNT(*) AS TotalVentas,

        SUM(m.valor_pagado) AS TotalRecaudado

        FROM membresia m

        INNER JOIN [plan] p

        ON m.id_Plan=p.id_plan

        GROUP BY p.nombre

        ORDER BY TotalVentas DESC
        """;

        try(Connection con = Conexion.obtener();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()){

            while(rs.next()){

                lista.add(new Object[]{

                        rs.getString(1),
                        rs.getInt(2),
                        rs.getBigDecimal(3)

                });

            }

        }

        return lista;

    }
}