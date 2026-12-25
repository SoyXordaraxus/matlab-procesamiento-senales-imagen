%% 
%% Aproximación de Señal con Colores Personalizados
clear; clc; close all;

% 1. Configuración de tiempo y señales
t = linspace(0, 2*pi, 1000); 
f_cuadrada = square(t); % Señal original
f_base = sin(t);        % Función base

% 2. Cálculo del coeficiente C12 (Fórmula de la imagen)
numerador = trapz(t, f_cuadrada .* f_base);
denominador = trapz(t, f_base.^2);
C12 = numerador / denominador;

% 3. Generación de señales resultantes
f_senoidal_aprox = C12 * f_base;
error = f_cuadrada - f_senoidal_aprox;

% 4. Creación de las gráficas
figure('Name', 'Analisis de aproximación', 'Color', 'b');

% Gráfica superior: Señales
subplot(2,1,1);
% Señal cuadrada en AZUL ('b')
plot(t, f_cuadrada, 'b', 'LineWidth', 2.5); hold on;
% Señal senoidal en AMARILLO ('y')
plot(t, f_senoidal_aprox, 'Color', [1 0.9 0], 'LineWidth', 2.5); 
title(['Aproximación Óptima (C_{12} = ', num2str(C12, 4), ')']);
legend('Señal Cuadrada (Azul)', 'Señal Senoidal (Amarillo)');
grid on;
axis([0 2*pi -1.5 1.5]);

% Gráfica inferior: Error
subplot(2,1,2);
% Gráfica de error en ROJO ('r')
plot(t, error, 'r', 'LineWidth', 1.5);
title('Señal de Error');
ylabel('Amplitud');
xlabel('Tiempo (rad)');
legend('Error (Rojo)');
grid on;

% Mostrar resultado en consola
fprintf('Coeficiente calculado: %.4f\n', C12);