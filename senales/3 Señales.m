%% Señal Senoidal
tasa = 100; % Puntos por segundo (frecuencia de muestreo)
tiempo = 0:1/tasa:2; % Vector de tiempo de 0 a 2 segundos
amp = 2; % Amplitud
fr = 2; % Frecuencia en Hertz (ciclos por segundo)
w = 2*pi*fr; % Frecuencia angular en radianes/segundo

% Se usa 'w' para asegurar que la frecuencia sea en Hz
y = amp * sin(w * tiempo); 

plot(tiempo, y,'g-')
title("Señal Senoidal")
xlabel("Tiempo (s)")
ylabel("Amplitud")

%% Señal Cuadrada 
% La función sign(sin(...)) crea una onda cuadrada con un ciclo del 50%
y2 = amp * sign(sin(w * tiempo));

% Grafica
plot(tiempo, y2, 'm-') 
title("Señal Cuadrada")
xlabel("Tiempo (s)")
ylabel("Amplitud")

%% Señal Triangular
% La combinación de arcoseno y seno crea una onda triangular de -1 a 1
y4 = amp * (2/pi) * asin(sin(w * tiempo));

% Grafica
plot(tiempo, y4, 'y-')
legend("Señal Triangular")
xlabel("Tiempo (s)")
ylabel("Amplitud")
