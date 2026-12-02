
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Gestión de Sucursales - Bembos</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f4f4;
            font-family: Arial, sans-serif;
        }

        .navbar-bembos {
            background-color: #c8102e;
        }

        .navbar-brand {
            font-weight: bold;
            color: white !important;
        }

        h2 {
            color: #c8102e;
            font-weight: bold;
        }

        .btn-bembos {
            background-color: #c8102e;
            color: white;
            border: none;
        }

        .btn-bembos:hover {
            background-color: #a50d25;
            color: white;
        }

        .card {
            border: none;
            border-radius: 10px;
        }

        .table thead th {
            background-color: #c8102e;
            color: white;
            white-space: nowrap;
        }

        .table tbody td {
            vertical-align: middle;
        }
    </style>
</head>

<body>

    <!-- Barra de navegación -->
    <nav class="navbar navbar-bembos">
        <div class="container">
            <span class="navbar-brand">
                BEMBOS - Gestión de Sucursales
            </span>
        </div>
    </nav>

    <div class="container my-5">

        <!-- Botón para volver al inicio -->
        <div class="mb-3">
            <a href="${pageContext.request.contextPath}/index.jsp"
               class="btn btn-outline-danger">
                ← Volver al inicio
            </a>
        </div>

        <h2 class="text-center mb-4">
            Gestión de Sucursales Bembos
        </h2>

        <!-- Formulario de registro -->
        <div class="card shadow-sm mb-5">

            <div class="card-header bg-white">
                <h5 class="mb-0 fw-bold">Registrar nueva sucursal</h5>
            </div>

            <div class="card-body">

                <form action="SucursalServlet" method="post">

                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">Nombre:</label>
                            <input type="text" class="form-control"
                                   name="nombre" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Región:</label>
                            <input type="text" class="form-control"
                                   name="region" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Provincia:</label>
                            <input type="text" class="form-control"
                                   name="provincia" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Distrito:</label>
                            <input type="text" class="form-control"
                                   name="distrito" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Dirección:</label>
                            <input type="text" class="form-control"
                                   name="direccion" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Gerente:</label>
                            <input type="text" class="form-control"
                                   name="gerente" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">DNI del gerente:</label>
                            <input type="text" class="form-control"
                                   name="dniGerente"
                                   maxlength="8"
                                   minlength="8"
                                   pattern="[0-9]{8}"
                                   inputmode="numeric"
                                   title="El DNI debe contener exactamente 8 números"
                                   required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Estado:</label>
                            <select name="estado" class="form-select" required>
                                <option value="true">Activo</option>
                                <option value="false">Inactivo</option>
                            </select>
                        </div>

                        <div class="col-12">
                            <button type="submit" class="btn btn-bembos px-4">
                                Registrar sucursal
                            </button>
                        </div>

                    </div>

                </form>

            </div>
        </div>

        <!-- Tabla de sucursales -->
        <div class="card shadow-sm">

            <div class="card-header bg-white">
                <h5 class="mb-0 fw-bold">Listado de sucursales</h5>
            </div>

            <div class="card-body">

                <div class="table-responsive">

                    <table class="table table-bordered table-hover text-center">

                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Región</th>
                                <th>Provincia</th>
                                <th>Distrito</th>
                                <th>Dirección</th>
                                <th>Fecha de registro</th>
                                <th>Gerente</th>
                                <th>DNI Gerente</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>

                        <tbody>

                            <c:forEach var="s" items="${sucursales}">

                                <tr>

                                    <td>${s.idSucursal}</td>
                                    <td>${s.nombre}</td>
                                    <td>${s.region}</td>
                                    <td>${s.provincia}</td>
                                    <td>${s.distrito}</td>
                                    <td>${s.direccion}</td>

                                    <td>
                                        <fmt:formatDate value="${s.fechaRegistro}"
                                                        pattern="dd/MM/yyyy HH:mm"/>
                                    </td>

                                    <td>${s.gerente}</td>
                                    <td>${s.dniGerente}</td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${s.estado}">
                                                <span class="badge bg-success">Activo</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-danger">Inactivo</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td>
                                        <div class="d-flex justify-content-center gap-2">

                                            <a href="SucursalServlet?id=${s.idSucursal}"
                                               class="btn btn-warning btn-sm">
                                                Editar
                                            </a>

                                            <form action="SucursalServlet"
                                                  method="post"
                                                  class="d-inline">

                                                <input type="hidden"
                                                       name="accion"
                                                       value="eliminar">

                                                <input type="hidden"
                                                       name="idSucursal"
                                                       value="${s.idSucursal}">

                                                <button type="submit"
                                                        class="btn btn-danger btn-sm"
                                                        onclick="return confirm('¿Estás seguro de eliminar esta sucursal?')">
                                                    Eliminar
                                                </button>

                                            </form>

                                        </div>
                                    </td>

                                </tr>

                            </c:forEach>

                            <c:if test="${empty sucursales}">
                                <tr>
                                    <td colspan="11" class="text-center text-muted">
                                        No hay sucursales registradas.
                                    </td>
                                </tr>
                            </c:if>

                        </tbody>

                    </table>

                </div>

            </div>
        </div>

    </div>

</body>
</html>
