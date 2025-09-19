function [t,X] = solveODE(m,c,k,X0,tspan)
        
    f = @(t,x) massSpringDamperSystem(x, m, c, k);
    [t,X] = ode45(f,tspan,X0);
end