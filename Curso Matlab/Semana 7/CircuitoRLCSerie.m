classdef CircuitoRLCSerie
    properties
        R % Resistencia en ohmios
        L % Inductancia en henrios
        C % Capacitancia en faradios
    end
    
    methods
        function obj = CircuitoRLCSerie(R, L, C)
            % Constructor para inicializar los valores de R, L y C
            obj.R = R;
            obj.L = L;
            obj.C = C;
        end
        
        function dYdt = ecuaciones(obj, t, Y, Vin)
            % Definir las ecuaciones diferenciales del sistema
            I = Y(1); % Corriente en el circuito
            Vc = Y(2); % Voltaje en el capacitor
            
            % Ecuación diferencial para la corriente en el circuito
            dI_dt = (Vin(t) - I * obj.R - Vc) / obj.L;
            
            % Ecuación para el voltaje del capacitor
            dVc_dt = I / obj.C;
            
            dYdt = [dI_dt; dVc_dt];
        end
        
        function [t, Y] = simular(obj, Vin, tspan, Y0)
            % Simular el circuito utilizando ode45
            % Vin: función manejadora @(t) que define el voltaje de entrada en función del tiempo
            % tspan: intervalo de tiempo [t0 tfinal]
            % Y0: condiciones iniciales [I0 Vc0]
            
            % Resolver las ecuaciones diferenciales
            [t, Y] = ode45(@(t, Y) obj.ecuaciones(t, Y, Vin), tspan, Y0);
        end

         function I = obtenerCorriente(obj, Vin, tspan, Y0)
            % Método para calcular y retornar la corriente en el circuito
            [t, Y] = obj.simular(Vin, tspan, Y0);
            I = Y(:, 1); % La corriente está en la primera columna de Y
         end

          function simularYMostrar(obj, Vin, tspan, Y0)
            % Método para simular y graficar la corriente y el voltaje
            [t, Y] = obj.simular(Vin, tspan, Y0);
            I = Y(:, 1); % Corriente en el circuito
            Vc = Y(:, 2); % Voltaje en el capacitor
            
            % Graficar los resultados
            figure;
            subplot(2, 1, 1);
            plot(t, I);
            xlabel('Tiempo (s)');
            ylabel('Corriente (A)');
            title('Corriente en el circuito (I)');
            
            subplot(2, 1, 2);
            plot(t, Vc);
            xlabel('Tiempo (s)');
            ylabel('Voltaje en el capacitor (V)');
            title('Voltaje en el capacitor (Vc)');
            
            grid on;
          end

      
    end
end