function [C,D]=newpoly(X,Y)
  %Datos
  % X -> vector de abscisas
  % Y -> vector de ordenadas
  %Resultados
  % C -> coeficientes del polinomio de Newton (forma estándar)
  % D -> tabla de diferencias divididas

  n = length(X);
  D = zeros(n,n);
  D(:,1) = Y'; % primera columna = valores de Y

  % Cálculo de la tabla de diferencias divididas
  for j = 2:n
    for k = j:n
      D(k,j) = (D(k,j-1) - D(k-1,j-1)) / (X(k) - X(k-j+1));
    endfor
  endfor

  % Construcción del polinomio en potencias de x
  C = D(n,n);
  for k = (n-1):-1:1
    C = conv(C, poly(X(k)));
    m = length(C);
    C(m) = C(m) + D(k,k);
  endfor
endfunction

