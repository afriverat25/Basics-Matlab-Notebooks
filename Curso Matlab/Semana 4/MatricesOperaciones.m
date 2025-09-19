

%%Definimos la matriz A con los coeficientes del sistema de ecuiones 

A = [2 3;-5 11];

B = [10;14] %Definimos el vectoro de respuesta 

% A* X = B Estrcutrua del sistema de ecuaciones 

X = inv(A)*B;
t = -2:0.1:4;
eq_1 = polyval(A(1,:),t);
eq_2 = polyval(A(1,:),t);

figure(1)
hold on
plot(t,eq_1,'LineWidth',2)
plot(t,eq_2)
plot(X(1),X(2),'ro','MarkerSize',2)


%% Ejercico 2


% Paso 1: Definir el conjunto de datos
x_data = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];
y_data = [1.2, 2.3, 3.1, 5.8, 8.5, 10.1, 13.2, 15.0, 18.1, 20.3];

% Mostrar los datos
disp('Datos x:');
disp(x_data);
disp('Datos y:');
disp(y_data);

% Grado del polinomio
n = 3; % Puedes cambiar esto a cualquier grado que desees

% Paso 2: Formar la matriz A y el vector B
A = zeros(length(x_data), n+1);
A(:,1) = x_data.^0;
A(:,2) = x_data.^1;
A(:,3) = x_data.^2;
A(:,4) = x_data.^3;

B = y_data';

% Mostrar la matriz A y el vector B
disp('Matriz A:');
disp(A);
disp('Vector B:');
disp(B);

% Paso 3: Calcular la pseudoinversa de A
A_pseudo_inv = pinv(A);  %%  inv(A'*A)*A'

% Mostrar la pseudoinversa de A
disp('Pseudoinversa de A:');
disp(A_pseudo_inv);

% Resolver el sistema para encontrar los coeficientes
x = A_pseudo_inv * B;

% Mostrar los coeficientes del polinomio
disp('Coeficientes del polinomio:');
disp(x);

% Paso 4: Evaluar la calidad del ajuste
y_fit = A * x; % Valores ajustados
MSE = mean((y_data' - y_fit).^2); % Error cuadrático medio

% Mostrar el error cuadrático medio
disp('Error cuadrático medio (MSE):');
disp(MSE);

% Paso 5: Graficar los datos y el polinomio ajustado
x_fit = linspace(min(x_data), max(x_data), 100);
y_fit_poly = fliplr(x')
y_fit_poly = polyval(y_fit_poly,x_fit);


figure;
plot(x_data, y_data, 'o', 'MarkerSize', 8, 'DisplayName', 'Datos');
hold on;
plot(x_fit, y_fit_poly, '-', 'LineWidth', 2, 'DisplayName', sprintf('Polinomio ajustado (grado %d)', n));
title('Ajuste de mínimos cuadrados usando pseudoinversa');
xlabel('x');
ylabel('y');
legend;
grid on;

%%  Ejercicio 3 


% Paso 1: Definir la geometría de la viga
L = 10; % Longitud de la viga en metros
A_pos = 0; % Posición del apoyo A (en metros desde el extremo izquierdo)
B_pos = L; % Posición del apoyo B (en metros desde el extremo izquierdo)

% Paso 2: Definir las fuerzas externas aplicadas
F = 500; % Magnitud de la fuerza externa en Newtons
F_pos = 2*L/3; % Posición de la fuerza externa (en metros desde el extremo izquierdo)

% Paso 3: Formar las ecuaciones de equilibrio
% Suma de fuerzas en la dirección vertical (ΣF_y = 0)
% R_A + R_B - F = 0
% 
% Suma de momentos respecto al apoyo A (ΣM_A = 0)
% - F * F_pos + R_B * B_pos = 0

% Matriz de coeficientes y vector de términos independientes
A = [1, 1; % Coeficientes de la ecuación de fuerzas
     0, B_pos]; % Coeficientes de la ecuación de momentos
B = [F; % Fuerza externa
     F * F_pos]; % Momento debido a la fuerza externa

% Paso 4: Resolver el sistema de ecuaciones lineales
reacciones = inv(A)*B;

% Mostrar las reacciones en los apoyos
R_A = reacciones(1);
R_B = reacciones(2);
disp('Reacciones en los apoyos:');
fprintf('Reacción en A (R_A): %.2f N\n', R_A);
fprintf('Reacción en B (R_B): %.2f N\n', R_B);

% Paso 5: Graficar la viga y las fuerzas
figure;
hold on;
plot([0, L], [0, 0], 'k', 'LineWidth', 4); % Viga
plot(A_pos, 0, 'go', 'MarkerSize', 10, 'MarkerFaceColor', 'g'); % Apoyo A
plot(B_pos, 0, 'go', 'MarkerSize', 10, 'MarkerFaceColor', 'g'); % Apoyo B
quiver(F_pos, 0, 0, -F/100, 'r', 'LineWidth', 2, 'MaxHeadSize',2 ); % Fuerza externa
text(F_pos, -0.5, sprintf('F = %.2f N', F), 'HorizontalAlignment', 'center');
title('Viga en equilibrio estático');
xlabel('Posición (m)');
ylabel('Fuerza (N)');
axis([0 L -F/100 1]);
grid on;
hold off;



%% 