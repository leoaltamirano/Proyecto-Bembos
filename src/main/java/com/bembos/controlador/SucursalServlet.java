package com.bembos.controlador;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.bembos.modelo.Sucursal;

import java.io.IOException;

import com.bembos.dao.SucursalDAO;

@WebServlet("/SucursalServlet")
public class SucursalServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private SucursalDAO dao = new SucursalDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        if (id != null) {
            try {
                int idSucursal = Integer.parseInt(id);

                Sucursal sucursal = dao.buscarPorId(idSucursal);

                if (sucursal == null) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND,
                            "Sucursal no encontrada");
                    return;
                }

                request.setAttribute("sucursal", sucursal);
                request.getRequestDispatcher("editar.jsp").forward(request, response);

            } catch (NumberFormatException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                        "ID de sucursal inválido");
            }

        } else {
            request.setAttribute("sucursales", dao.listar());
            request.getRequestDispatcher("sucursales.jsp").forward(request, response);
        }
    }
    

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String accion = request.getParameter("accion");

        // ELIMINAR
        if ("eliminar".equals(accion)) {
            try {
                int id = Integer.parseInt(request.getParameter("idSucursal"));

                if (id <= 0) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                            "ID de sucursal inválido");
                    return;
                }

                boolean eliminado = dao.eliminar(id);

                if (eliminado) {
                    response.sendRedirect(request.getContextPath() + "/SucursalServlet");
                } else {
                    response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                            "No se pudo eliminar la sucursal");
                }

            } catch (NumberFormatException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                        "ID de sucursal inválido");
            }
            return;
        }

        // OBTENER DATOS
        String nombre = request.getParameter("nombre");
        String region = request.getParameter("region");
        String provincia = request.getParameter("provincia");
        String distrito = request.getParameter("distrito");
        String direccion = request.getParameter("direccion");
        String gerente = request.getParameter("gerente");
        String dniGerente = request.getParameter("dniGerente");
        String estado = request.getParameter("estado");
        String id = request.getParameter("idSucursal");

        // VALIDAR CAMPOS OBLIGATORIOS
        if (nombre == null || nombre.trim().isEmpty()
                || region == null || region.trim().isEmpty()
                || provincia == null || provincia.trim().isEmpty()
                || distrito == null || distrito.trim().isEmpty()
                || direccion == null || direccion.trim().isEmpty()
                || gerente == null || gerente.trim().isEmpty()
                || dniGerente == null || dniGerente.trim().isEmpty()) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Todos los campos son obligatorios");
            return;
        }

        // VALIDAR DNI
        if (!dniGerente.matches("[0-9]{8}")) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "El DNI debe contener exactamente 8 números");
            return;
        }

        // VALIDAR ESTADO
        if (!"true".equals(estado) && !"false".equals(estado)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "El estado seleccionado no es válido");
            return;
        }

        // VALIDAR ID EN CASO DE ACTUALIZACIÓN
        if (id != null && !id.isEmpty()) {
            try {
                if (Integer.parseInt(id) <= 0) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                            "ID de sucursal inválido");
                    return;
                }
            } catch (NumberFormatException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                        "ID de sucursal inválido");
                return;
            }
        }

        // CREAR SUCURSAL
        Sucursal sucursal = new Sucursal();

        sucursal.setNombre(nombre.trim());
        sucursal.setRegion(region.trim());
        sucursal.setProvincia(provincia.trim());
        sucursal.setDistrito(distrito.trim());
        sucursal.setDireccion(direccion.trim());
        sucursal.setGerente(gerente.trim());
        sucursal.setDniGerente(dniGerente);
        sucursal.setEstado(Boolean.parseBoolean(estado));

        boolean resultado;

        if (id != null && !id.isEmpty()) {
            sucursal.setIdSucursal(Integer.parseInt(id));
            resultado = dao.actualizar(sucursal);
        } else {
            resultado = dao.registrar(sucursal);
        }

        if (resultado) {
            response.sendRedirect(request.getContextPath() + "/SucursalServlet");
        } else {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "No se pudo guardar la sucursal");
        }
    }

}