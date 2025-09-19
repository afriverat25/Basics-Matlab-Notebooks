%% Ejercicio1 
close all 
clear
% Parámetros del problema
v0 = 20;           % Velocidad inicial (m/s)
theta = 45;        % Ángulo de lanzamiento (grados)
g = 9.81;          % Aceleración debida a la gravedad (m/s^2)

% Convertir el ángulo a radianes
theta_rad = deg2rad(theta);

% Componentes de la velocidad inicial
v0x = v0 * cos(theta_rad); % Componente x de la velocidad inicial
v0y = v0 * sin(theta_rad); % Componente y de la velocidad inicial

% Tiempo total de vuelo
t_total = 2 * v0y / g;

% Vector de tiempo
t = linspace(0, t_total, 1000);

% Trayectoria del proyectil
x = v0x * t;                   % Posición en x
y = v0y * t - 0.5 * g * t.^2;  % Posición en 

% Anotaciones adicionales
hold on;
plot(x, zeros(size(x)), 'k--'); % Línea del suelo
legend('Trayectoria', 'Suelo');

% Graficar la trayectoria
figure;
grid on;
hold on;
axis([min(x) max(x) min(y)-1 max(y)+1]);

for i = 1:length(t)

    plot(x(i), y(i), 'ko', 'MarkerSize', 10, 'MarkerFaceColor', 'k');
    plot(x(1,1:i), y(1,1:i), 'b', 'LineWidth', 1.5);

    % Pausa para mantener la animación
    pause(0.01);
    
    % Limpiar figura para el siguiente paso
    cla;
end

hold off
figure;
plot(x, y, 'b', 'LineWidth', 1.5);
title('Trayectoria del Proyectil');
xlabel('Distancia horizontal (m)');
ylabel('Altura (m)');
grid on;






%% Ejercicio 2 

% Parámetros del sistema
m = 1;        % Masa del bloque (kg)
k = 4;        % Constante del resorte (N/m)

% Frecuencia angular
omega = sqrt(k/m);

% Condiciones iniciales
x0 = 3;       % Posición inicial
v0 = -2;       % Velocidad inicial
g = 9.81;   % Gravedad
% Tiempo de simulación
t = linspace(0, 10, 1000);  % Vector de tiempo de 0 a 10 segundos
omega = sqrt(k/m);
B = v0/omega;
% Solución analítica sin amortiguamiento
% x = x0 * cos(omega * t)+B* sin(omega*t);

% Solución analítica con gravedad
A = x0 + (m*g)/k;
B = v0 / omega;
x = A * cos(omega * t) + B * sin(omega * t) - (m*g)/k;

% Dimensiones del resorte y el bloque
block_height = 0.2;  % Altura del bloque
spring_length = 2;   % Longitud natural del resorte

% Crear figura y ejes
figure;
hold on;
axis([-1 1 min(x)-1 max(x)+1]);

% Bucle para animación
for i = 1:length(t)
    % Posición actual del bloque y del extremo del resorte
    block_position = x(i);
    spring_top = block_position + spring_length;
    
    % Dibujar resorte
    plot([0 0], [block_position, x0], 'k', 'LineWidth', 2);
    
    % Dibujar bloque
    rectangle('Position', [-block_height/2, block_position - block_height/2, block_height, block_height], 'FaceColor', 'b');
    
    % Actualizar título con el tiempo
    title(['Tiempo: ', num2str(t(i)), ' segundos']);
    
    % Pausa para mantener la animación
    pause(0.01);
    
    % Limpiar figura para el siguiente paso
    cla;
end

figure(2)
plot(t,x,'LineWidth', 2)
grid on 
title('Posicion de la masa')