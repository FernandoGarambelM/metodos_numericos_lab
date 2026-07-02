function [C,X,Y]=cheby(fun,n,a,b)
  %Datos:
  % fun -> función a aproximar (cadena de texto)
  % n   -> grado del polinomio
  % a,b -> intervalo [a,b]
  %Resultados:
  % C -> coeficientes del polinomio de Chebyshev
  % X -> nodos de Chebyshev
  % Y -> valores de la función en esos nodos

  if nargin == 2
    a = -1;
    b = 1;
  endif

  d = pi / (2*n + 2);
  C = zeros(1, n+1);

  % Cálculo de los nodos de Chebyshev
  for k = 1:n+1
    X(k) = cos((2*k - 1) * d);
  endfor

  % Transformar los nodos al intervalo [a,b]
  X = (b - a) * X / 2 + (a + b) / 2;

  x = X; % variable local para eval
  Y = eval(fun); % evaluar la función en los nodos

  % Cálculo de los coeficientes
  for k = 1:n+1
    z = (2*k - 1) * d;
    for j = 1:n+1
      C(j) = C(j) + Y(k) * cos((j-1)*z);
    endfor
  endfor

  C = 2*C / (n+1);
  C(1) = C(1)/2;
endfunction

