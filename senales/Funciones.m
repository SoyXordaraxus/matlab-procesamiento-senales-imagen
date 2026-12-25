%% Recreación Progresiva de la Aproximación (4 Etapas)
clear; clc; close all;

% 1. Configuración de parámetros (según tus imágenes)
t = linspace(0, 2*pi, 1000);
f_cuadrada = square(t); % Señal original f(t)
armonicos_lista = [1, 3, 5, 7]; % Los 4 armónicos impares
nombres = {'1 función (C_1)', '2 funciones (C_1, C_3)', ...
           '3 funciones (C_1, C_3, C_5)', '4 funciones (C_1, C_3, C_5, C_7)'};

figure('Color', 'b', 'Name', 'Aproximación Progresiva');

f_acumulada = zeros(size(t));

% 2. Bucle para generar las 4 gráficas
for i = 1:4
    r = armonicos_lista(i);
    
    % Calculamos el nuevo armónico y lo sumamos a la aproximación
    % Basado en Cr = 4/(pi*r) de tu imagen
    nuevo_armonico = (4/(pi*r)) * sin(r*t);
    f_acumulada = f_acumulada + nuevo_armonico;
    
    % Cálculo del error para esta etapa
    error = f_cuadrada - f_acumulada;
    
    % --- Gráfica de Señales ---
    subplot(4, 2, 2*i-1);
    plot(t, f_cuadrada, 'b', 'LineWidth', 1.5); hold on;
    plot(t, f_acumulada, 'Color', [1 0.8 0], 'LineWidth', 1.5);
    ylabel('f(t)');
    title(nombres{i});
    grid on;
    if i < 4, set(gca, 'XTickLabel', []); end % Limpia el eje X para estética
    
    % --- Gráfica de Error ---
    subplot(4, 2, 2*i);
    plot(t, error, 'r', 'LineWidth', 1);
    ylabel('Error');
    grid on;
    if i < 4, set(gca, 'XTickLabel', []); end
end

xlabel('Tiempo (0 a 2\pi)');