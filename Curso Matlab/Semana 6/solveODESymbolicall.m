function resultado = solveODESymbolicall()
    syms m c k 
    syms x(t)
    
    ode = m*diff(x,t,2) + c*diff(x,t,1)+k*x == 0;

    resultado = dsolve(ode);

end