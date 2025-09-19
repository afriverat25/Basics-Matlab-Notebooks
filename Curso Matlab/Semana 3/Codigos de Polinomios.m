% Datos experimentales (tiempo y posición)
t_data = [0, 1, 2, 3, 4];  % Tiempo en segundos
x_data = [0, 1, 8, 27, 64];  % Posición en metros

% Interpolación polinómica de grado 4
p = polyfit(t_data, x_data, 4);  % Polinomio de grado 4 que interpola los datos

% Definir el tiempo para la interpolación fina
t_interp = linspace(0, 4, 100);  % Intervalo de tiempo para la interpolación más suave

% Evaluar el polinomio en el intervalo de tiempo de interpolación
x_interp = polyval(p, t_interp);

% Graficar datos experimentales y la interpolación polinómica
figure;
plot(t_data, x_data, 'bo', 'MarkerSize', 8);  % Datos experimentales
hold on;
plot(t_interp, x_interp, 'r-', 'LineWidth', 2);  % Interpolación polinómica
hold off;
title('Interpolación Polinómica de Datos Experimentales');
xlabel('Tiempo (s)');
ylabel('Posición (m)');
legend('Datos Experimentales', 'Interpolación Polinómica', 'Location', 'best');
grid on;


%%

% Constantes
g = 9.8;  % Aceleración debido a la gravedad (m/s^2)

% Condiciones iniciales para el proyectil 1
v0_1 = 30;  % Velocidad inicial (m/s)
theta_1 = deg2rad(45);  % Ángulo de lanzamiento (grados)
x0_1 = 0; y0_1 = 0;  % Posición inicial (m)

% Condiciones iniciales para el proyectil 2
v0_2 = 40;  % Velocidad inicial (m/s)
theta_2 = deg2rad(135);  % Ángulo de lanzamiento (grados)
x0_2 = 60; y0_2 = 0;  % Posición inicial (m)


% Tiempo
t = linspace(0, 5, 1000);  % Tiempo de 0 a 5 segundos

% Cálculo de las coordenadas x e y para ambos proyectiles
x1 = x0_1 + v0_1 * cos(theta_1) * t;
y1 = y0_1 + v0_1 * sin(theta_1) * t - 0.5 * g * t.^2;

x2 = x0_2 + v0_2 * cos(theta_2) * t;
y2 = y0_2 + v0_2 * sin(theta_2) * t - 0.5 * g * t.^2;

% Graficar las trayectorias
figure;
plot(x1, y1, 'b', 'DisplayName', 'Proyectil 1');
hold on;
plot(x2, y2, 'r', 'DisplayName', 'Proyectil 2');
xlabel('Distancia Horizontal (m)');
ylabel('Distancia Vertical (m)');
title('Movimiento de Dos Proyectiles');
legend;
grid on;

syms x

coeff1 =- 0.5 * g*x^2+v0_1 * sin(theta_1)*x +y0_1  % Coeficientes de 2x^3 - 5x^2 + 3x - 1
coeff2 = -0.5 * g*x^2+v0_2 * sin(theta_2)*x +x0_2       % Coeficientes de x^2 - 4x + 2

intersection_points = solve(coeff1 == coeff2, x)