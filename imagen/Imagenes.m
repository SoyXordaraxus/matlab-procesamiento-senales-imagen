I=imread('Fondo2.jpg');
[m,n]=size(I)
imshow(I);%ver la imagen
%J=rgb2gray(I)
figure; imagesc(J), colormap(gray)%color negro
figure; imagesc(J), colormap(jet)%saturada de color
figure; imagesc(J), colormap(winter)%saturada de azul
%imwrite(I,'Fondo2.jpg')
P= imread('Fondo2.jpg');
figure; imshow(P);
K = imadjust(P,[0.3 0.7],[]);
figure; imshow(K)

