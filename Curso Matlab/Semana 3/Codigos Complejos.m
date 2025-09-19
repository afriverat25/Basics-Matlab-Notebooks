% Parámetros del circuito
R = 10;           % Resistencia (ohmios)
L = 0.1;          % Inductancia (henrios)
C = 100e-6;       % Capacitancia (faradios)
V0 = 10;          % Voltaje de la fuente (voltios)
omega = 100;      % Frecuencia angular (rad/s)

% Impedancias de los componentes
Z_R = R;                               % Impedancia de la resistencia
Z_L = 1j * omega * L;                  % Impedancia del inductor
Z_C = 1 / (1j * omega * C);            % Impedancia del capacitor

% Impedancia total del circuito en serie
Z_total = Z_R + Z_L + Z_C;

% Corriente compleja en el circuito
I = V0 / Z_total;

% Magnitud y ángulo de la corriente
I_magnitude = abs(I);
I_angle = angle(I);

% Mostrar resultados
disp('Impedancia de la resistencia:'); disp(Z_R);
disp('Impedancia del inductor:'); disp(Z_L);
disp('Impedancia del capacitor:'); disp(Z_C);
disp('Impedancia total del circuito:'); disp(Z_total);
disp('Corriente compleja I:'); disp(I);
disp('Magnitud de la corriente I:'); disp(I_magnitude);
disp('Ángulo de la corriente I:'); disp(I_angle);

% Graficar la corriente en el dominio del tiempo
t = linspace(0, 0.1, 1000); % Vector de tiempo de 0 a 0.1 segundos
V_t = V0 * exp(1j * omega * t); % Voltaje de la fuente en el tiempo
I_t = I * exp(1j * omega * t);  % Corriente en el tiempo

figure;
subplot(2, 1, 1);
plot(t, real(V_t), 'b', 'LineWidth', 1.5);
title('Voltaje de la Fuente');
xlabel('Tiempo (s)');
ylabel('Voltaje (V)');
grid on;

subplot(2, 1, 2);
plot(t, real(I_t), 'r', 'LineWidth', 1.5);
title('Corriente en el Circuito');
xlabel('Tiempo (s)');
ylabel('Corriente (A)');
grid on;

% 
%% 

% Coeficientes del polinomio
a = 1;
b = complex(1, 2); % 1 + 2i
c = complex(3, 4); % 3 + 4i

% Resolver la ecuación cuadrática usando la fórmula general
discriminant = b^2 - 4*a*c;
z1 = (-b + sqrt(discriminant)) / (2*a);
z2 = (-b - sqrt(discriminant)) / (2*a);

% Verificar las soluciones
check1 = a*z1^2 + b*z1 + c;
check2 = a*z2^2 + b*z2 + c;

% Mostrar resultados
disp('Raíces de la ecuación cuadrática:');
disp('z1 ='); disp(z1);
disp('z2 ='); disp(z2);

disp('Verificación de las soluciones:');
disp('a*z1^2 + b*z1 + c ='); disp(check1);
disp('a*z2^2 + b*z2 + c ='); disp(check2);

% Graficar las soluciones en el plano complejo
figure;
plot(real(z1), imag(z1), 'ro', 'LineWidth', 2);
hold on;
plot(real(z2), imag(z2), 'bo', 'LineWidth', 2);
title('Raíces de la Ecuación Cuadrática en el Plano Complejo');
xlabel('Parte Real');
ylabel('Parte Imaginaria');
legend('z1', 'z2');
grid on;
axis equal;