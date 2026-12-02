package com.bembos.dao;

import java.sql.Connection;
import java.util.List;
import com.bembos.modelo.Sucursal;

public class PruebaConexion {

    public static void main(String[] args) {

        Connection conexion = Conexion.conectar();

        if (conexion != null) {
            System.out.println("¡Conexión exitosa con Bembos!");
        } else {
            System.out.println("Error al conectar con la base de datos.");
        }
        
        SucursalDAO dao = new SucursalDAO();

        List<Sucursal> sucursales = dao.listar();

        for (Sucursal s : sucursales) {
            System.out.println("ID: " + s.getIdSucursal());
            System.out.println("Nombre: " + s.getNombre());
            System.out.println("Región: " + s.getRegion());
            System.out.println("----------------------");
        }
        
        System.out.println("=== BUSCAR SUCURSAL POR ID ===");

        Sucursal sucursal = dao.buscarPorId(2);

        if (sucursal != null) {
            System.out.println("ID: " + sucursal.getIdSucursal());
            System.out.println("Nombre: " + sucursal.getNombre());
            System.out.println("Región: " + sucursal.getRegion());
        } else {
            System.out.println("Sucursal no encontrada.");
        }
        
        System.out.println("=== PROBAR ACTUALIZAR SUCURSAL ===");

        Sucursal sucursalActualizar = dao.buscarPorId(2);

        if (sucursalActualizar != null) {

            boolean actualizado = dao.actualizar(sucursalActualizar);

            if (actualizado) {
                System.out.println("Sucursal actualizada correctamente.");
            } else {
                System.out.println("No se pudo actualizar la sucursal.");
            }

        } else {
            System.out.println("Sucursal no encontrada.");
        }
        
        System.out.println("=== PROBAR ELIMINAR SUCURSAL ===");

        boolean eliminado = dao.eliminar(3);

        if (eliminado) {
            System.out.println("Sucursal eliminada correctamente.");
        } else {
            System.out.println("No se pudo eliminar la sucursal.");
        }

    }
    
    
}