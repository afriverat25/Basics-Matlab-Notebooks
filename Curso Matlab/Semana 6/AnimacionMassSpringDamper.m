function AnimacionMassSpringDamper(t,X)
    figure()
    for i = 1:length(t)
       
        plot(t(1:i),X(1:i,:),'LineWidth',2)
        hold on 
        plot(t(i),X(i,:),'*','MarkerSize',10,'MarkerFaceColor','b')
        grid on 

        pause(0.01)

        cla;
    end
end