<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Arrays" %>
<%@ page import="java.text.DecimalFormat" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resultado del Cálculo</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <div class="contenedor">
        <h1>Resultado del Análisis</h1>

        <%
            // Recibimos los 4 parametros del formulario
            String[] entradas = {
                request.getParameter("valor1"),
                request.getParameter("valor2"),
                request.getParameter("valor3"),
                request.getParameter("valor4")
            };

            // Lista para guardar solo los campos que el usuario lleno
            ArrayList<Double> valores = new ArrayList<Double>();
            boolean hayError = false;
            String mensajeError = "";

            // Recorremos las entradas para validar y convertir a numero
            for (int i = 0; i < entradas.length; i++) {
                if (entradas[i] != null && !entradas[i].trim().isEmpty()) {
                    try {
                        // Reemplazamos coma por punto por si se escribe decimal con coma
                        String textoLimpio = entradas[i].trim().replace(",", ".");
                        double numero = Double.parseDouble(textoLimpio);

                        if (numero <= 0) {
                            hayError = true;
                            mensajeError = "Todos los valores ingresados deben ser mayores que cero.";
                            break;
                        }

                        valores.add(numero);
                    } catch (NumberFormatException e) {
                        hayError = true;
                        mensajeError = "Uno de los datos ingresados no es un número válido.";
                        break;
                    }
                }
            }

            // Formato para mostrar los resultados con 2 decimales
            DecimalFormat df = new DecimalFormat("0.00");

            // Variables para guardar los resultados segun la figura
            String nombreFigura = "";
            String tipoTriangulo = "";
            double radio = 0;
            double diametro = 0;
            double circunferencia = 0;
            double perimetro = 0;
            double area = 0;
            double base = 0;
            double altura = 0;
            double ladoCuadrado = 0;

            // Si no hubo error al leer los numeros, identificamos la figura
            if (!hayError) {
                int cantidad = valores.size();

                if (cantidad == 0) {
                    hayError = true;
                    mensajeError = "Debe ingresar al menos un valor numérico para poder calcular.";

                } else if (cantidad == 1) {
                    // Con 1 solo valor se trata de un circulo (el valor es el radio)
                    nombreFigura = "Círculo";
                    radio = valores.get(0);
                    diametro = 2 * radio;
                    circunferencia = 2 * Math.PI * radio;
                    area = Math.PI * Math.pow(radio, 2);

                } else if (cantidad == 3) {
                    // Con 3 valores verificamos si forman un triangulo valido
                    double a = valores.get(0);
                    double b = valores.get(1);
                    double c = valores.get(2);

                    // Desigualdad triangular: la suma de dos lados debe ser mayor al tercero
                    if ((a + b > c) && (a + c > b) && (b + c > a)) {
                        nombreFigura = "Triángulo";

                        // Clasificacion segun sus lados
                        if (a == b && b == c) {
                            tipoTriangulo = "Equilátero (todos los lados son iguales)";
                        } else if (a == b || a == c || b == c) {
                            tipoTriangulo = "Isósceles (dos lados son iguales)";
                        } else {
                            tipoTriangulo = "Escaleno (todos los lados son diferentes)";
                        }

                        // Calculo del area usando la formula de Heron
                        perimetro = a + b + c;
                        double s = perimetro / 2.0;
                        area = Math.sqrt(s * (s - a) * (s - b) * (s - c));
                    } else {
                        hayError = true;
                        mensajeError = "Los tres valores ingresados no forman un triángulo válido. La suma de dos lados siempre debe ser mayor que el tercer lado.";
                    }

                } else if (cantidad == 4) {
                    // Pasamos los 4 valores a un arreglo y los ordenamos de menor a mayor
                    // Asi podemos verificar facilmente si son 4 iguales o 2 pares iguales sin importar el orden
                    double[] lados = new double[4];
                    for (int i = 0; i < 4; i++) {
                        lados[i] = valores.get(i);
                    }
                    Arrays.sort(lados);

                    if (lados[0] == lados[1] && lados[1] == lados[2] && lados[2] == lados[3]) {
                        // Los 4 lados son iguales -> Cuadrado
                        nombreFigura = "Cuadrado";
                        ladoCuadrado = lados[0];
                        perimetro = ladoCuadrado * 4;
                        area = Math.pow(ladoCuadrado, 2);

                    } else if (lados[0] == lados[1] && lados[2] == lados[3]) {
                        // Hay dos pares de lados iguales -> Rectangulo
                        nombreFigura = "Rectángulo";
                        altura = lados[0];
                        base = lados[2];
                        perimetro = 2 * (base + altura);
                        area = base * altura;

                    } else {
                        hayError = true;
                        mensajeError = "Los 4 valores ingresados no corresponden a un cuadrado ni a un rectángulo.";
                    }

                } else {
                    // Caso cuando se ingresan exactamente 2 valores
                    hayError = true;
                    mensajeError = "Con 2 valores no es posible identificar una figura. Ingrese 1 valor (círculo), 3 valores (triángulo) o 4 valores (cuadrado o rectángulo).";
                }
            }
        %>

        <% if (hayError) { %>
            <div class="caja-error">
                <strong>Error:</strong> <%= mensajeError %>
            </div>
        <% } else { %>
            <div class="caja-resultado">
                <h2>Figura identificada: <%= nombreFigura %></h2>

                <ul class="lista-datos">
                    <% if (nombreFigura.equals("Círculo")) { %>
                        <li><strong>Radio:</strong> <%= df.format(radio) %></li>
                        <li><strong>Diámetro:</strong> <%= df.format(diametro) %></li>
                        <li><strong>Circunferencia:</strong> <%= df.format(circunferencia) %></li>
                        <li><strong>Área:</strong> <%= df.format(area) %></li>

                    <% } else if (nombreFigura.equals("Cuadrado")) { %>
                        <li><strong>Lado:</strong> <%= df.format(ladoCuadrado) %></li>
                        <li><strong>Perímetro:</strong> <%= df.format(perimetro) %></li>
                        <li><strong>Área:</strong> <%= df.format(area) %></li>

                    <% } else if (nombreFigura.equals("Rectángulo")) { %>
                        <li><strong>Base:</strong> <%= df.format(base) %></li>
                        <li><strong>Altura:</strong> <%= df.format(altura) %></li>
                        <li><strong>Perímetro:</strong> <%= df.format(perimetro) %></li>
                        <li><strong>Área:</strong> <%= df.format(area) %></li>

                    <% } else if (nombreFigura.equals("Triángulo")) { %>
                        <li><strong>Lados ingresados:</strong> <%= df.format(valores.get(0)) %>, <%= df.format(valores.get(1)) %> y <%= df.format(valores.get(2)) %></li>
                        <li><strong>Tipo de triángulo:</strong> <%= tipoTriangulo %></li>
                        <li><strong>Perímetro:</strong> <%= df.format(perimetro) %></li>
                        <li><strong>Área (Fórmula de Herón):</strong> <%= df.format(area) %></li>
                    <% } %>
                </ul>
            </div>
        <% } %>

        <a href="index.jsp" class="enlace-volver">Volver al formulario</a>
    </div>
</body>
</html>
