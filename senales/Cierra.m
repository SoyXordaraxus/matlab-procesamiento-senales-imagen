% Parámetros de la señal
f = 2;        % Frecuencia en Hz
Fs = 1000;    % Frecuencia de muestreo (muestras por segundo)
t_dur = 2;    % Duración de la señal en segundos

% Crea el vector de tiempo
t = 0:1/Fs:t_dur;

% Genera la señal triangular manualmente
% Esta fórmula crea una onda que sube de -1 a 1 y luego baja a -1
y = 2 * abs(2 * mod(t * f, 1) - 1) - 1;

% Grafica la señal
plot(t, y);
ylim([-1.2, 1.2]);
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Señal Triangular (Manual)');
grid on;