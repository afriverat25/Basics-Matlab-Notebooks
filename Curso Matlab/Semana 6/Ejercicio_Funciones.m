
%%

% Definir la función anónima
f = @(x, y) sin(sqrt(x.^2 + y.^2));

% Convertir a una función de una sola variable
f_single_var = @(v) f(v(1), v(2));
x0 = [0, 0];  % Valores iniciales
x_min = fminsearch(f_single_var, x0);

% Crear una malla de puntos
[X, Y] = meshgrid(linspace(-5, 5, 100), linspace(-5, 5, 100));
Z = f(X, Y);

% Graficar la superficie
figure;
surf(X, Y, Z);
hold on;

% Graficar el punto mínimo encontrado
plot3(x_min(1), x_min(2), f(x_min(1), x_min(2)), 'ro', 'MarkerSize', 10, 'LineWidth', 2);
title('Superficie de la función y punto mínimo');
xlabel('x');
ylabel('y');
zlabel('f(x, y)');
colorbar;
grid on;
hold off;


%% 

% Definir parámetros
r = 0.5; % tasa de crecimiento
K = 1000; % capacidad de carga

% Definir la ecuación diferencial como una función anónima
odeFunc = @(t, P) r * P * (1 - P / K);

% Definir el intervalo de tiempo en el que queremos resolver la ODE
tspan = [0 20]; % de 0 a 20 unidades de tiempo

% Definir la condición inicial
P0 = 100;

% Usar ode45 para resolver la ODE
[t, P] = ode45(odeFunc, tspan, P0);

% Graficar la solución
figure;
plot(t, P, '-o');
title('Crecimiento de una población de bacterias');
xlabel('Tiempo t');
ylabel('Población P(t)');
grid on;