%SEÑAL SENOIDAL
A = 1; %amplitud
phi = 0; %angulo de fase
f = 60; %frecuencia
w = 2*pi*f; %calcula la frecuencia en radianes por segundo 
% con la frecuencia que se da
T = 1/f;
N = 3; %numero de periodos
r = 360; %define la ersolucion con la que se realiza el calculo de la onda senoidal
%este valor empleara para la definicion de la variable de tiempo
t = [0:T/r:N*T];
y = A*sin(w*t+phi);
plot(t,y); %imprime

