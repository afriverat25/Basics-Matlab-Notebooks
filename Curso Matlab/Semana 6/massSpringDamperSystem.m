function dxdt = massSpringDamperSystem(x, m, c, k)
    dxdt = zeros(2,1);

    dxdt(1) = x(2);
    dxdt(2) = (1/m)*(-c*x(2)-k*x(1));
end 