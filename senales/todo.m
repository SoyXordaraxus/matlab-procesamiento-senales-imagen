

%%
tasa=100;
tiempo=0:1/tasa:2*pi;
amp=2;
fr=2;
w=2*pi*fr;
y=amp*sin(fr*tiempo);
plot(tiempo,y)

%%
ciclo=50;
y2=amp*square(tiempo*fr,ciclo);
plot(tiempo,y2)
title("Señal Cuadrada")

%%
y3=amp*sawtooth(tiempo*fr,.8)
plot(tiempo,y3)

%%
y4=amp*sawtooth(tiempo*fr,.5)
plot(tiempo,y4)