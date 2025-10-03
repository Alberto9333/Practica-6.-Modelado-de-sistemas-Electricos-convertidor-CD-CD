tspan = [0 5e-3];
x0 = [0; 0];


[t, x] = ode45(@sis_electrico_convertidor, tspan, x0);

subplot(2,1,1);
plot(t, x(:,1), 'r', 'LineWidth', 2);
title('Corriente en el inductor');
grid on;

subplot(2,1,2);
plot(t, x(:,2) , 'b', 'LineWidth', 2);
title('Voltaje en el capacitor');
grid on;