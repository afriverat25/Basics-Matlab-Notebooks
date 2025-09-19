classdef DampedOscillator < MassSpringDamper

    properties
        frecuencia
    end

    methods
        function obj = DampedOscillator(m,c,k,x0,v0)  
            obj@MassSpringDamper(m,c,k,x0,v0)
            obj.frecuencia = sqrt(k/m);
        end
    end

end