<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Calculadora de Figuras Geométricas</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <div class="contenedor">
        <h1>Identificación y Cálculo de Figuras Geométricas</h1>
        <p class="descripcion">
            Ingrese los valores numéricos en cualquiera de los campos disponibles.
            El sistema detectará automáticamente la figura y calculará sus medidas.
        </p>

        <!-- Formulario que envia los 4 valores a procesarFigura.jsp por POST -->
        <form action="procesarFigura.jsp" method="post">
            <div class="grupo-campo">
                <label for="valor1">Valor 1:</label>
                <input type="number" id="valor1" name="valor1" step="any" placeholder="Ej: 5">
            </div>

            <div class="grupo-campo">
                <label for="valor2">Valor 2:</label>
                <input type="number" id="valor2" name="valor2" step="any" placeholder="Opcional">
            </div>

            <div class="grupo-campo">
                <label for="valor3">Valor 3:</label>
                <input type="number" id="valor3" name="valor3" step="any" placeholder="Opcional">
            </div>

            <div class="grupo-campo">
                <label for="valor4">Valor 4:</label>
                <input type="number" id="valor4" name="valor4" step="any" placeholder="Opcional">
            </div>

            <div class="botones">
                <button type="submit" class="btn-enviar">Calcular Figura</button>
                <button type="reset" class="btn-limpiar">Limpiar</button>
            </div>
        </form>

        <!-- Guia rapida para el usuario -->
        <div class="ayuda">
            <strong>¿Cómo ingresar los datos?</strong>
            <ul>
                <li><strong>Círculo:</strong> ingrese 1 solo valor (radio) en cualquier campo.</li>
                <li><strong>Triángulo:</strong> ingrese 3 valores válidos en cualquier posición.</li>
                <li><strong>Cuadrado:</strong> ingrese 4 valores iguales.</li>
                <li><strong>Rectángulo:</strong> ingrese 4 valores formando dos pares iguales.</li>
            </ul>
        </div>
    </div>
</body>
</html>
