function [C,L]=lagran(X,Y)
%Datos
% -X es un vector que contiene la lista de las abscisas
% -Y es un vector que contiene la lista de las ordenadas
%Resultados
% - C es la matriz que contiene los coeficientes del polinomio interpolador de Lagrange
% - L es la matriz que contiene los coeficientes de los polinomios coeficientes de Lagrange

w = length(X);
n = w - 1;
L = zeros(w, w);

% Formación de los polinomios coeficientes de Lagrange
for k = 1:n+1
  V = 1;
  for j = 1:n+1
    if k ~= j
      V = conv(V, poly(X(j))) / (X(k) - X(j));
    endif
  endfor
  L(k,:) = V;
endfor

% Cálculo de los coeficientes del polinomio interpolador de Lagrange
C = Y * L;
endfunction

