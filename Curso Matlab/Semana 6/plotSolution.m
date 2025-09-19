function plotSolution(t,x)
    
    figure()
    subplot(2,1,1)
    plot(t,x(:,1),'LineWidth',2,'Color',[0.8500 0.3250 0.0980])
    grid on 
    xlabel('Tiempo')
    ylabel('Posicion')

    subplot(2,1,2)
    plot(t,x(:,2),'LineWidth',2)
    grid on 
    xlabel('Tiempo')
    ylabel('Velocidad')
end