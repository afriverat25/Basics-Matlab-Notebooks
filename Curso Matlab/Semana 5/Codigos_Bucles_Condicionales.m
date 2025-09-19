%% Ejerciio 1 
i = 4;

if mod(i, 2) == 0
    disp(['El número ', num2str(i), ' es par.'])
else
    disp(['El número ', num2str(i), ' es impar.'])
end

%% Ejercicio 2

% Parámetros iniciales
h0 = 100; % Altura inicial en metros
v0 = 0; % Velocidad inicial en m/s
g = 9.81; % Aceleración debida a la gravedad en m/s^2
dt = 1; % Incremento de tiempo en segundos

% Variables iniciales
t = 0; % Tiempo inicial
h = h0; % Altura actual
v = v0; % Velocidad actual

% Bucle while para calcular la posición y velocidad hasta que el objeto toque el suelo
while h > 0
    % Mostrar los resultados actuales
    fprintf('Tiempo: %d s, Altura: %.2f m, Velocidad: %.2f m/s\n', t, h, v);
    
    % Actualizar la velocidad y la posición
    v = v + g * dt; % v = v0 + g*t
    h = h - v * dt; % h = h0 - v*t
    
    % Incrementar el tiempo
    t = t + dt;
end

% Mostrar el momento en que el objeto toca el suelo
fprintf('El objeto ha tocado el suelo en t = %d s.\n', t);


%% Ejercicio 3 

% Parámetros iniciales
v0 = 50; % Velocidad inicial en m/s
theta = 45; % Ángulo de lanzamiento en grados
g = 9.81; % Aceleración debida a la gravedad en m/s^2
dt = 0.1; % Incremento de tiempo en segundos

% Convertir ángulo a radianes
theta_rad = deg2rad(theta);

% Calcular el tiempo total de vuelo
t_total = (2 * v0 * sin(theta_rad)) / g;

Vec_x = [];
Vec_y = [];

% Bucle for para calcular la trayectoria del proyectil
for t = 0:dt:t_total
    % Calcular las posiciones x e y
    x = v0 * cos(theta_rad) * t;
    y = v0 * sin(theta_rad) * t - 0.5 * g * t^2;
    
    % Mostrar los resultados actuales
    fprintf('Tiempo: %.1f s, Posición X: %.2f m, Posición Y: %.2f m\n', t, x, y);

    Vec_x = [Vec_x x];
    Vec_y = [Vec_y y];
    
    % Verificar si el proyectil ha tocado el suelo
    if y < 0
        fprintf('El proyectil ha tocado el suelo en t = %.1f s.\n', t);
        break;
    end
end

figure(1)
hold on 
plot(Vec_x,Vec_y,'LineWidth',2)
title('Trayectoria del Poryectil')
xlabel('X(m)')
ylabel('Y(m)')
grid on


%% Ejercicio Propuesto 

% Parámetros iniciales
T0 = 100; % Temperatura inicial del objeto en grados Celsius
Ta = 25; % Temperatura ambiente en grados Celsius
k = 0.01; % Constante de enfriamiento
dt = 1; % Incremento de tiempo en segundos
t_total = 1000; % Tiempo total de simulación en segundos
tolerance = 0.01; % Tolerancia para considerar que la temperatura ha alcanzado el equilibrio

% Variable inicial
T = T0; % Temperatura actual del objeto
t = 0; % Tiempo inicial

% Arreglos para almacenar los resultados
time_array = []; % Arreglo para el tiempo
temperature_array = []; % Arreglo para la temperatura

% Bucle for para simular el enfriamiento
for t = 0:dt:t_total
    % Guardar los resultados actuales
    time_array = [time_array, t];
    temperature_array = [temperature_array, T];
    
    % Mostrar la temperatura actual
    fprintf('Tiempo: %d s, Temperatura: %.2f °C\n', t, T);
    
    % Calcular la nueva temperatura
    dT = -k * (T - Ta) * dt; % Cambio en la temperatura
    T = T + dT; % Actualizar la temperatura
    
    % Verificar si la temperatura está cerca de la temperatura ambiente
    if abs(T - Ta) < tolerance
        fprintf('El objeto ha alcanzado el equilibrio térmico en t = %d s.\n', t);
        break;
    end
end

% Mostrar un mensaje si el objeto no ha alcanzado el equilibrio térmico en el tiempo simulado
if abs(T - Ta) >= tolerance
    fprintf('El objeto no ha alcanzado el equilibrio térmico en el tiempo simulado (t_total = %d s).\n', t_total);
end


figure(1);
hold on 
% Graficar los resultados
for i = 1:length(temperature_array)
    plot(time_array(1,1:i), temperature_array(1,1:i), 'b', 'LineWidth', 2);
    plot(time_array(1,i),temperature_array(1,i),'ko','MarkerSize',10)
    xlabel('Tiempo (s)');
    ylabel('Temperatura (°C)');
    title('Enfriamiento de un Objeto t = ',time_array(1,i));
    grid on;

     % Pausa para mantener la animación
    pause(0.01);
    
    % Limpiar figura para el siguiente paso
    cla;
end

figure(2)
hold off
plot(time_array(1,1:i), temperature_array(1,1:i), 'b', 'LineWidth', 2);
xlabel('Tiempo (s)');
ylabel('Temperatura (°C)');
title('Enfriamiento de un Objeto');
grid on;