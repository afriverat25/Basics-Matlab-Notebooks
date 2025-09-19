
R = 10; % Resistencia en ohmios
L = 0.1; % Inductancia en henrios
C = 1e-6; % Capacitancia en faradios

% Crear un objeto de la clase CircuitoRLCSerie
circuito = CircuitoRLCSerie(R, L, C);

% Definir el voltaje de entrada como una función seno
Vin = @(t) sin(1000 * t); % Voltaje de entrada, señal senoidal de 1 kHz

% Condiciones iniciales
I0 = 0; % Corriente inicial en el circuito
Vc0 = 0; % Voltaje inicial en el capacitor

% Intervalo de tiempo de simulación
tspan = [0 0.01]; % En segundos

% Calcular la corriente en el circuito
I = circuito.obtenerCorriente(Vin, tspan, [I0 Vc0]);

% Mostrar los resultados de la simulación (corriente y voltaje)
circuito.simularYMostrar(Vin, tspan, [I0 Vc0]);
