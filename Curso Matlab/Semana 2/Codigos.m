
% Longitudes de los lados del triángulo
a = 5;
b = 7;
c = 8;

% Calcular el ángulo C usando la ley de cosenos
cos_C = (a^2 + b^2 - c^2) / (2 * a * b);
C = acos(cos_C); % Ángulo en radianes

% Convertir el ángulo a grados
C_deg = rad2deg(C);

% Mostrar los resultados
fprintf('Ángulo C: %.2f grados\n', C_deg);
, 
% Graficar el triángulo
figure;
hold on;

% Coordenadas de los vértices del triángulo
A = [0, 0];
B = [a, 0];
C_coord = [b * cos(C), b * sin(C)];

% Graficar los lados del triángulo
plot([A(1), B(1)], [A(2), B(2)], 'b', 'LineWidth', 2);
plot([B(1), C_coord(1)], [B(2), C_coord(2)], 'r', 'LineWidth', 2);
plot([C_coord(1), A(1)], [C_coord(2), A(2)], 'g', 'LineWidth', 2);

% Marcar los vértices del triángulo
plot(A(1), A(2), 'ko', 'MarkerSize', 10, 'MarkerFaceColor', 'k');
plot(B(1), B(2), 'ko', 'MarkerSize', 10, 'MarkerFaceColor', 'k');
plot(C_coord(1), C_coord(2), 'ko', 'MarkerSize', 10, 'MarkerFaceColor', 'k');

% Configurar la gráfica
title('Triángulo usando la Ley de Cosenos');
xlabel('Eje X');
ylabel('Eje Y');
axis equal;
grid on;
hold off;
%% 


% Longitudes de los segmentos del brazo robótico
L1 = 3;
L2 = 2;

% Posición objetivo (x, y)
x_target = 4;
y_target = 2;
L3 = sqrt(x_target^2 + y_target^2);
% Calcular el ángulo theta2 usando la ley de cosenos
cos_theta2 = (-L3^2 + L1^2 + L2^2) / (2 * L1 * L2);
theta2 = pi- acos(cos_theta2);

% Calcular el ángulo theta1 usando la ley de senos y cosenos
k1 = L1 + L2 * cos(theta2);
k2 = L2 * sin(theta2);
theta1 = atan2(y_target, x_target) - atan2(k2, k1);

% Convertir los ángulos a grados
theta1_deg = rad2deg(theta1);
theta2_deg = rad2deg(theta2);

% Mostrar los resultados
fprintf('Ángulo theta1: %.2f grados\n', theta1_deg);

fprintf('Ángulo theta2: %.2f grados\n', theta2_deg);


% Visualización del brazo robótico
figure;
hold on;
plot([0, L1*cos(theta1)], [0, L1*sin(theta1)], 'b', 'LineWidth', 2);
plot([L1*cos(theta1), x_target], [L1*sin(theta1), y_target], 'r', 'LineWidth', 2);
plot(x_target, y_target, 'ko', 'MarkerSize', 10, 'MarkerFaceColor', 'k');
title('Brazo Robótico');
xlabel('Eje X');
ylabel('Eje Y');
axis equal;
grid on;
hold off;

%% 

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