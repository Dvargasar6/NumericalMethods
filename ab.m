function  E = ab (f, a, b, ya, M)

% Entrada  - f funcion creada con @
%          - a y b son los extremos izquierdo y derecho
%          - ya es la condicion inicial  y(a)
%          - M es el numero de pasos
% Salida   - E = [T', Y'] donde T es el vector de abscisas y
%            Y es el vector de ordenadas

%  METODOS NUMERICOS: Programas en Matlab
% (c) 2004 por John H. Mathews y Kurtis D. Fink
%  Software complementario acompa�ando al texto:
%  METODOS NUMERICOS con Matlab, Cuarta Edicion
%  ISBN: 0-13-065248-2
%  Prentice-Hall Pub. Inc.
%  One Lake Street
%  Upper Saddle River, NJ 07458

h = (b - a) / M;
T = zeros(1, M+1);
Y = zeros(1, M+1);
T = a:h:b;
Y(1) = ya;
for j= 1:3
    Y(j+1)=Y(j)+(h)*feval(f,T(j)+(h/2),Y(j)+(h/2)*feval(f,T(j),Y(j)));
end
for  j = 4:M
   Y(j+1) = Y(j) + (h/24) *(55*feval(f,T(j),Y(j))-59*feval(f,T(j-1),Y(j-1))+37*feval(f,T(j-2),Y(j-2))-9*feval(f,T(j-3),Y(j-3)));
end

E = [T', Y'];