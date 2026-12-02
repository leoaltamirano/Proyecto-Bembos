
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sistema de Gestión Bembos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
		    background-color: #f5f5f5;
		    font-family: Arial, sans-serif;
		    min-height: 100vh;
		    display: flex;
		    flex-direction: column;
		}

        .navbar {
            background-color: #c8102e;
        }

        .hero {
            background: white;
            padding: 45px;
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        }

        .hero h1 {
            font-weight: bold;
            color: #252525;
        }

        .feature-card {
            background: white;
            border: none;
            border-radius: 10px;
            padding: 25px;
            height: 100%;
            box-shadow: 0 3px 10px rgba(0,0,0,0.06);
            transition: transform 0.2s;
        }

        .feature-card:hover {
            transform: translateY(-5px);
        }

        .feature-icon {
            font-size: 32px;
            margin-bottom: 12px;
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

        footer {
		    background-color: #252525;
		    color: white;
		    padding: 18px;
		    margin-top: 60px;
		    width: 100%;
		}
    </style>
</head>

<body>

    <!-- Barra de navegación -->
    <nav class="navbar navbar-dark">
        <div class="container">
            <span class="navbar-brand fw-bold">
                BEMBOS | Gestión de Sucursales
            </span>
        </div>
    </nav>

    <main class="container mt-5 flex-grow-1">

        <!-- Bienvenida -->
        <section class="hero mb-4">
            <h1>Bienvenido al Sistema de Gestión de Sucursales</h1>

            <p class="text-secondary mt-3">
                Administra, registra y controla las sucursales de
                Bembos a nivel nacional desde una sola plataforma.
            </p>

            <hr class="my-4">

            <a href="${pageContext.request.contextPath}/SucursalServlet"
               class="btn btn-bembos btn-lg">
                Gestionar sucursales →
            </a>
        </section>

        <!-- Información del sistema -->
        <h4 class="fw-bold mb-3">¿Qué puedes hacer en el sistema?</h4>

        <div class="row g-4">

            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon">🏢</div>
                    <h5 class="fw-bold">Registrar sucursales</h5>
                    <p class="text-secondary mb-0">
                        Registra nuevas sucursales ingresando
                        su información y datos correspondientes.
                    </p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon">📋</div>
                    <h5 class="fw-bold">Administrar información</h5>
                    <p class="text-secondary mb-0">
                        Consulta, actualiza y elimina los registros
                        de las sucursales existentes.
                    </p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon">📍</div>
                    <h5 class="fw-bold">Control de sucursales</h5>
                    <p class="text-secondary mb-0">
                        Visualiza la ubicación, los gerentes
                        y el estado de cada sucursal.
                    </p>
                </div>
            </div>

        </div>

    </main>

    <!-- Pie de página -->
    <footer class="text-center">
        <p class="mb-1 fw-bold">BEMBOS - Sistema de Gestión de Sucursales</p>
        <small>Proyecto académico | 2026</small>
    </footer>

</body>
</html>
