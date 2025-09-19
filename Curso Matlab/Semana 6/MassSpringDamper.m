classdef MassSpringDamper 
    
    properties
        m % masa 
        c %Coeficiente de amortiguamiento 
        k %Coeficiente del Resorte 
        x0 %Posicion incial 
        v0 % velocidad inciales 
    end
    
    methods
        function obj = MassSpringDamper(m,c,k,x0,v0)
            obj.m = m;
            obj.c = c;
            obj.k = k;
            obj.x0 = x0;
            obj.v0 = v0;
        end

        function dxdt = SystemaEcuaciones(obj,x)  %% X = [X1 X2]
            dxdt = zeros(2,1);
            dxdt(1) = x(2);
            dxdt(2) = -(obj.k/obj.m)*x(1)-(obj.c/obj.m)*x(2);
        end

        function [t,x] = solucionNumerica(obj,tspan)
            condiciones_inciales = [obj.x0 obj.v0];
            f = @(t,x) obj.SystemaEcuaciones(x);
            [t,x] = ode45(f,tspan,condiciones_inciales);
        end
        
        function plotSolutionPosition(~,t,x)
            plot(t,x(:,1),'LineWidth',2)
            grid on 
            xlabel('Tiempo t')
            ylabel('Desplazamiento x(t)')
            title('Solucion Del Sistema Masa Resorte-Amortiguador')
        end

        function plotSolutionVelocity(~,t,x)
            plot(t,x(:,2),'LineWidth',2)
            grid on 
            xlabel('Tiempo t')
            ylabel('Velocidad v(t)')
            title('Solucion Del Sistema Masa Resorte-Amortiguador')
        end
        
        function sol = SolucionNumerica(obj)
            syms x(t)
         
            
            ode = obj.m*diff(x,t,2)+obj.c*diff(x,t,1)+obj.k*x == 0;
        
            sol = dsolve(ode);
        end

    end


end