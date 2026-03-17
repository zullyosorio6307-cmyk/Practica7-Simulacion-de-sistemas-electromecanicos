clear; clc; close all;

Ra = 2; 
La = 0.023;
Ke = 0.01; 
Kt = 0.01; 
b = 0.0012; 
J = 0.001;
va = 1;

tspan = [0 10];       
x0 = [0; 0];         

[t, x] = ode45(@(t, x) motor(t, x, Ra, La, Ke, Kt, b, J, va), tspan, x0);

figure('Name', 'Respuesta del Motor DC');

subplot(2,1,1);
plot(t, x(:,1), 'c', 'LineWidth', 1.5);
ylabel('Corriente i_a (A)');
title('Respuesta en el Tiempo (ode45)');
grid on;

subplot(2,1,2);
plot(t, x(:,2), 'y', 'LineWidth', 1.5);
ylabel('Velocidad \omega (rad/s)');
xlabel('Tiempo (s)');
grid on;