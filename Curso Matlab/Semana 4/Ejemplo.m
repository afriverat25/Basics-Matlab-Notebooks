

% Datos experimentales (tiempo y posición)
t_data = [0, 1, 2, 3, 4];  % Tiempo en segundos
x_data = [0, 1, 8, 27, 64];  % Posición en metros

plot(t_data,x_data)

p = polyfit(t_data,x_data,2)

t_int = linspace(0,4,100)

x_inter = polyval(p,t_int)

figure(1)
plot(t_data,x_data)
hold on 
plot(t_int,x_inter)