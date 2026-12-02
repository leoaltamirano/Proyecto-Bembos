
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Sucursal - Bembos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f4f4;
            font-family: Arial, sans-serif;
        }

        .navbar {
            background-color: #c8102e;
        }

        .navbar-brand {
            color: white;
            font-weight: bold;
        }

        h2 {
            color: #c8102e;
            font-weight: bold;
        }

        .card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .btn-bembos {
            background-color: #c8102e;
            color: white;
        }

        .btn-bembos:hover {
            background-color: #a50d25;
            color: white;
        }

        .form-label {
            font-weight: 500;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-dark">
    <div class="container">
        <span class="navbar-brand">
            BEMBOS - Gestión de Sucursales
        </span>
    </div>
</nav>

<div class="container mt-4 mb-5">

    <h2 class="text-center mb-4">
        Editar Sucursal Bembos
    </h2>

    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-6">

            <div class="card">
                <div class="card-header bg-white fw-bold">
                    Modificar datos de la sucursal
                </div>

                <div class="card-body p-4">

                    <form action="SucursalServlet" method="post">

                        <input type="hidden" name="idSucursal"
                               value="${sucursal.idSucursal}">

                        <div class="mb-3">
                            <label class="form-label">Nombre:</label>
                            <input type="text" class="form-control"
                                   name="nombre"
                                   value="${sucursal.nombre}" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Región:</label>
                            <input type="text" class="form-control"
                                   name="region"
                                   value="${sucursal.region}" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Provincia:</label>
                            <input type="text" class="form-control"
                                   name="provincia"
                                   value="${sucursal.provincia}" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Distrito:</label>
                            <input type="text" class="form-control"
                                   name="distrito"
                                   value="${sucursal.distrito}" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Dirección:</label>
                            <input type="text" class="form-control"
                                   name="direccion"
                                   value="${sucursal.direccion}" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Gerente:</label>
                            <input type="text" class="form-control"
                                   name="gerente"
                                   value="${sucursal.gerente}" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">DNI del gerente:</label>
                            <input type="text" class="form-control"
                                   name="dniGerente"
                                   value="${sucursal.dniGerente}"
                                   maxlength="8"
                                   minlength="8"
                                   pattern="[0-9]{8}"
                                   title="El DNI debe contener exactamente 8 números"
                                   required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label">Estado:</label>

                            <select class="form-select" name="estado">
                                <option value="true"
                                    ${sucursal.estado ? 'selected' : ''}>
                                    Activo
                                </option>

                                <option value="false"
                                    ${!sucursal.estado ? 'selected' : ''}>
                                    Inactivo
                                </option>
                            </select>
                        </div>

                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-bembos">
                                Guardar cambios
                            </button>

                            <a href="${pageContext.request.contextPath}/SucursalServlet"
                               class="btn btn-secondary">
                                Cancelar
                            </a>
                        </div>

                    </form>

                </div>
            </div>

        </div>
    </div>

</div>

</body>
</html>
