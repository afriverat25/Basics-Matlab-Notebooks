%% Ejercicio 1 

% Parámetros del problema para el primer proyectil
v0_1 = 60; % Velocidad inicial en m/s
theta_1 = 30; % Ángulo de lanzamiento en grados
x0_1 = 0; % Posición inicial en x del primer proyectil
y0_1 = 0; % Posición inicial en y del primer proyectil

% Parámetros del problema para el segundo proyectil
v0_2 = 45; % Velocidad inicial en m/s
theta_2 = 60; % Ángulo de lanzamiento en grados
x0_2 = 10; % Posición inicial en x del segundo proyectil
y0_2 = 0; % Posición inicial en y del segundo proyectil

g = 9.81; % Aceleración debida a la gravedad en m/s^2

% Convertir ángulos a radianes
theta_1 = deg2rad(theta_1);
theta_2 = deg2rad(theta_2);

% Componentes de la velocidad inicial
v0x_1 = v0_1 * cos(theta_1); % Componente horizontal del primer proyectil
v0y_1 = v0_1 * sin(theta_1); % Componente vertical del primer proyectil
v0x_2 = v0_2 * cos(theta_2); % Componente horizontal del segundo proyectil
v0y_2 = v0_2 * sin(theta_2); % Componente vertical del segundo proyectil

% Tiempo de vuelo
t_flight_1 = (v0y_1 + sqrt(v0y_1^2 + 2 * g * y0_1)) / g;
t_flight_2 = (v0y_2 + sqrt(v0y_2^2 + 2 * g * y0_2)) / g;

% Vector de tiempo
t_1 = linspace(0, t_flight_1, 100);
t_2 = linspace(0, t_flight_2, 100);

% Trayectoria del primer proyectil
x_1 = x0_1 + v0x_1 * t_1; % Posición en x del primer proyectil
y_1 = y0_1 + v0y_1 * t_1 - 0.5 * g * t_1.^2; % Posición en y del primer proyectil

% Trayectoria del segundo proyectil
x_2 = x0_2 + v0x_2 * t_2; % Posición en x del segundo proyectil
y_2 = y0_2 + v0y_2 * t_2 - 0.5 * g * t_2.^2; % Posición en y del segundo proyectil

% Puntos clave para el primer proyectil
x_max_1 = max(x_1); % Distancia máxima del primer proyectil
y_max_1 = max(y_1); % Altura máxima del primer proyectil

% Puntos clave para el segundo proyectil
x_max_2 = max(x_2); % Distancia máxima del segundo proyectil
y_max_2 = max(y_2); % Altura máxima del segundo proyectil

% Graficar las trayectorias
figure;
plot(x_1, y_1,'LineWidth', 2);
hold on;
plot(x_2, y_2, 'LineWidth', 2);
plot(x_max_1, 0, 'bo', 'MarkerSize', 10, 'MarkerFaceColor', 'b'); % Punto de impacto del primer proyectil
plot(x_max_2, 0, 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r'); % Punto de impacto del segundo proyectil
% Añadir etiquetas y título
title('Comparación de Trayectorias de Dos Proyectiles con Diferentes Posiciones Iniciales');
xlabel('Distancia horizontal (m)');
ylabel('Altura (m)');
legend('Trayectoria Proyectil 1', 'Trayectoria Proyectil 2', 'Impacto Proyectil 1', 'Impacto Proyectil 2', 'Location', 'Best');
grid on;

hold off;


%% Ejercicio 2 
% Parámetros del sistema
m1 = 15; % Masa 1 (kg)
m2 = 10; % Masa 2 (kg)
k1 = 5; % Constante del resorte 1 (N/m)
k2 = 3.4; % Constante del resorte 2 (N/m)
phi = 45; % Fase Inicial 
phi_rad = deg2rad(phi);

% Condiciones iniciales
x1_0 = 1; % Posición inicial de la masa 1 (m)
x2_0 = 0; % Posición inicial de la masa 2 (m)
v1_0 = 0; % Velocidad incial masa 1
v2_0 = 1;% Velocidad incial masa 2

% Encontrar las frecuencias naturales
a = m1 * m2;
b = 0;
c = -(m1 * k2 + m2 * (k1 + k2));
d = 0;
e = k1 * k2;

% Coeficientes para resolver la ecuación cúbica en omega^2
p = [-a b c d e];
omega_sq = roots(p);

% Filtrar raíces positivas reales
omega_sq = omega_sq(imag(omega_sq) == 0 & real(omega_sq) > 0);
omega = sqrt(real(omega_sq));

% Calcular las constantes usando condiciones iniciales
A = [cos(phi_rad) sin(phi_rad) 0 0; -omega*sin(phi_rad) omega*cos(phi_rad) 0 0; 
0 0 cos(phi_rad) sin(phi_rad);0 0 -omega*sin(phi_rad) omega*cos(phi_rad)];
B = [x1_0;v1_0;x2_0;v2_0];
Sol =  inv(A)*B;

% Tiempo de simulación
t_vals = linspace(0, 10, 1000);

% Soluciones para las posiciones de las masas
x1_vals = Sol(1) * cos(omega * t_vals) + Sol(2) * sin(-omega * t_vals);
x2_vals = Sol(3) * cos(omega * t_vals) +Sol(4) * sin(-omega * t_vals);

% Graficar posiciones
figure;
plot(t_vals, x1_vals, 'r-', 'LineWidth', 2); hold on;
plot(t_vals, x2_vals, 'b-', 'LineWidth', 2);
xlabel('Tiempo (s)');
ylabel('Posición (m)');
legend('Masa 1', 'Masa 2');
title('Posiciones de las masas en el sistema de doble resorte');
grid on;

%% Ejerccicio 3 


t = [0 0.131 0.263 0.394 0.526 0.657 0.789 0.92	1.052 1.18 1.315 1.447 1.57	1.710 1.842	1.973 2.10 2.236 2.368 2.5];
V = [0 0.131 0.260 0.384 0.50 0.61 0.70 0.79 0.868 0.92 0.96 0.99 0.99 0.99 0.963 0.919 0.86 0.786 0.698 0.598];

P = polyfit(t,V,3);

figure(1)
plot(t,V,'o','MarkerSize',10)
hold on 
plot(t,polyval(P,t),'LineStyle','--','LineWidth',2)
grid on 
legend('Datos Experimentos','Interpolacion','Location','best')
title('Interpolacion Polinomica')
ylabel('Velocidad')
xlabel('Tiempo(s)')

syms x 


fun_vel = 0;

for i =  0:length(P)-1
    fun_vel = fun_vel + P(i+1)*x^(length(P)-i);
end

Pos = int(fun_vel);
Ace = diff(fun_vel);

figure(2)
subplot(3,1,1)
plot(t,polyval(P,t),'LineWidth',2)
grid on 
subtitle('Velcidad');xlabel('t');ylabel('m/s')
subplot(3,1,2)
plot(t,subs(Pos,x,t),'LineWidth',2)
grid on 
subtitle('Posicion');xlabel('t');ylabel('m')
subplot(3,1,3)
plot(t,subs(Ace,x,t),'LineWidth',2)
subtitle('Aceleracion');xlabel('t');ylabel('m/s^2')
grid on 


%% Ejercicio 4 
% Definición del sistema de ecuaciones
A = [2, -1, 3; 
     1, 0, -2; 
     3, 2, -4];

b = [5; -1; 3];

% Resolución del sistema
x_sol = A \ b;

% Definición del rango de la cuadrícula para la gráfica
[x, y] = meshgrid(linspace(-10, 10, 50), linspace(-10, 10, 50));

% Cálculo de z para cada plano
z1 = (5 - 2*x + y) / 3;
z2 = (-1 - x) / -2;
z3 = (3 - 3*x - 2*y) / -4;

% Gráfica de los planos
figure;
hold on;
surf(x, y, z1, 'FaceAlpha', 0.5, 'EdgeColor', 'none');
surf(x, y, z2, 'FaceAlpha', 0.5, 'EdgeColor', 'none');
surf(x, y, z3, 'FaceAlpha', 0.5, 'EdgeColor', 'none');

% Añadir la solución como un punto
plot3(x_sol(1), x_sol(2), x_sol(3), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');

% Configuración de la gráfica
xlabel('x');
ylabel('y');
zlabel('z');
grid on;
legend('2x - y + 3z = 5', 'x - 2z = -1', '3x + 2y - 4z = 3', 'Solución');
title('Gráfica de los Planos y su Intersección');
hold off;


%% Ejercicio 5 

% Coeficientes del polinomio de aceleración a(t) = at^3 + bt^2 + ct + d
a_coef = 0.1;
b_coef = -0.2;
c_coef = 0.3;
d_coef = 1;

% Parámetros iniciales
v0 = 5;     % velocidad inicial (m/s)
x0 = 0;     % posición inicial (m)
T = 10;     % tiempo total (s)
dt = 0.1;   % paso de tiempo (s)

% Número de pasos
N = T / dt;

% Inicialización de vectores para almacenar resultados
v = zeros(1, N); % vector de velocidades
x = zeros(1, N); % vector de posiciones
t = zeros(1, N); % vector de tiempos
a_t = zeros(1, N); % vector de tiempos7

% Condiciones iniciales
v(1) = v0;
x(1) = x0;
t(1) = 0;

% Implementación del método de Euler
for i = 2:N
    % Actualización del tiempo
    t(i) = t(i-1) + dt;
    
    % Cálculo de la aceleración en el tiempo actual
    a_t(i) = a_coef * t(i-1)^3 + b_coef * t(i-1)^2 + c_coef * t(i-1) + d_coef;
    
    % Actualización de la velocidad
    v(i) = v(i-1) + a_t(i) * dt;
    
    % Actualización de la posición
    x(i) = x(i-1) + v(i-1) * dt;
end

% Gráfica de los resultados
figure;
subplot(3,1,1);
plot(t, v, 'b');
xlabel('Tiempo (s)');
ylabel('Velocidad (m/s)');
title('Velocidad del Vehículo con Aceleración Variable');
grid on;

subplot(3,1,2);
plot(t, x, 'r');
xlabel('Tiempo (s)');
ylabel('Posición (m)');
title('Posición del Vehículo con Aceleración Variable');
grid on;

subplot(3,1,3);
plot(t, a_t, 'r');
xlabel('Tiempo (s)');
ylabel('Aceleración (m/s^2)');
title('Aceleración Variable');
grid on;