% Script para calcular el coeficiente de aproximación C12
clear; clc;

% 1. Definir el tiempo y las señales
t = linspace(0, 1, 1000); % Intervalo de tiempo [0, 1]
f1 = square(2 * pi * 5 * t); % Señal cuadrada de 5 Hz (f1)
f2 = sin(2 * pi * 5 * t);    % Señal senoidal de 5 Hz (f2)

% 2. Implementar la fórmula de la imagen
% Numerador: Integral de f1 * f2
numerador = trapz(t, f1 .* f2);

% Denominador: Integral de f2^2 (Energía de f2)
denominador = trapz(t, f2.^2);

% Cálculo del coeficiente óptimo
C12 = numerador / denominador;

% 3. Calcular la aproximación y el error
f1_aprox = C12 * f2;
error = f1 - f1_aprox;

% 4. Mostrar resultados
fprintf('El coeficiente óptimo C12 es: %.4f\n', C12);

% Graficar
figure('Color', 'w');
subplot(2,1,1);
plot(t, f1, 'k--', 'LineWidth', 1.5); hold on;
plot(t, f1_aprox, 'r', 'LineWidth', 2);
title(['Aproximación de Señal Cuadrada (C_{12} = ', num2str(C12), ')']);
legend('Señal Cuadrada Original', 'Aproximación Senoidal');
grid on;

subplot(2,1,2);
plot(t, error, 'g');
title('Señal de Error (e = f1 - C_{12}f2)');
legend('Error Cuadrático Mínimo');
grid on;