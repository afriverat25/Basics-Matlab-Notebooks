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

% Paso 1: Definir los polinomios simbólicos
syms x

% Definimos un polinomio simbólico
polinomio1 = (x - 1)*(x + 2)*(x - 3);
disp('Polinomio original:');
disp(polinomio1);


% Expandir el polinomio
expandido = expand(polinomio1);
disp('Polinomio expandido:');
disp(expandido);

factorizado = factor(simplificado);
disp('Polinomio factorizado:');

disp(factorizado);

% Paso 3: Evaluar los polinomios en un rango de valores

% Definimos el rango de x para graficar
x_vals = linspace(-4, 4, 100);

% Evaluamos el polinomio expandido en el rango de x
y_vals_exp = subs(expandido, x, x_vals);

% Evaluamos el polinomio original en el rango de x
y_vals_orig = subs(polinomio1, x, x_vals);

% Paso 4: Graficar el polinomio original y el expandido

figure;
plot(x_vals, double(y_vals_orig), 'r', 'LineWidth', 2); % Polinomio original en rojo
hold on;
plot(x_vals, double(y_vals_exp), 'b', 'LineWidth', 2); % Polinomio expandido en azul
title('Polinomio Original y Expandido');
xlabel('x');
ylabel('f(x)');
legend('Original', 'Expandido');
grid on;
hold off;

%%
syms x y 

Vel_1 = x^2 - 2*x + 1;
Vel_2 = x^2 + x - 2;

Pos_1 = int(Vel_1);
Pos_1 = simplify(Pos_1)
Pos_2 = int(Vel_2);
Pos_2 = simplify(Pos_2)

Acele_1 = diff(Vel_1);
Acele_2 = diff(Vel_2);

intersection_points = solve(Pos_1 == Pos_2, x);
intersection_points = double(intersection_points);


% Crear gráficos
figure;

% Gráfico de posiciones
subplot(3, 1, 1);
fplot(Pos_1,[-2,5])
hold on 
fplot(Pos_2,[-2,5])
plot(intersection_points(1), double(subs(Pos_1, x, intersection_points(1))), 'ro');
plot(intersection_points(2), double(subs(Pos_1, x, intersection_points(2))), 'ro');
title('Posición vs. Tiempo');
xlabel('Tiempo (t)');
ylabel('Posición (x)');
grid on;
hold off

subplot(3, 1, 2);
fplot(Vel_1,[-2,5])
hold on 
fplot(Vel_2,[-2,5])
title('Velocidad vs. Tiempo');
xlabel('Tiempo (t)');
ylabel('Velocidad (x)');
grid on;
hold off

subplot(3, 1, 3);
fplot(Acele_1,[-2,5])
hold on 
fplot(Acele_2,[-2,5])
title('Aceleracion vs. Tiempo');
xlabel('Tiempo (t)');
ylabel('Aceleracion (x)');
grid on;
hold off



%% Ejercicio 

% Paso 1: Definir las variables simbólicas
syms t A omega0 zeta omega_d m k c

% Definir la frecuencia natural y amortiguada
omega0 = sqrt(k/m);
omega_d = omega0 * sqrt(1 - zeta^2);

% Paso 2: Definir la posición del sistema masa-resorte-amortiguador
x = A * exp(-zeta * omega0 * t) * cos(omega_d * t);

% Mostrar la posición
disp('Posición del sistema masa-resorte-amortiguador:');
disp(x);

% Paso 3: Calcular la velocidad
v = diff(x, t);

% Mostrar la velocidad
disp('Velocidad del sistema masa-resorte-amortiguador:');
disp(simplify(v));

% Paso 4: Evaluar la posición y velocidad en un rango de tiempo
time = linspace(0, 10, 1000); % 10 segundos de simulación con 1000 puntos
A_val = 1; % Amplitud inicial
zeta_val = 0.1; % Coeficiente de amortiguamiento
omega0_val = sqrt(10); % Supongamos k/m = 10
omega_d_val = omega0_val * sqrt(1 - zeta_val^2);

% Evaluar las funciones en los valores dados
x_func = subs(x, [A, omega0, zeta, omega_d], [A_val, omega0_val, zeta_val, omega_d_val]);
v_func = subs(v, [A, omega0, zeta, omega_d], [A_val, omega0_val, zeta_val, omega_d_val]);

% Calcular la posición y la velocidad
x_values = subs(x_func,t,time);
v_values = subs(v_func,t,time);

% Paso 5: Graficar la posición y la velocidad
figure;
subplot(2,1,1);
plot(time, x_values);
title('Posición del Sistema Masa-Resorte-Amortiguador');
xlabel('Tiempo (s)');
ylabel('Posición x(t)');
grid on;

subplot(2,1,2);
plot(time, v_values);
title('Velocidad del Sistema Masa-Resorte-Amortiguador');
xlabel('Tiempo (s)');
ylabel('Velocidad v(t)');
grid on;

