function roots = bairstow(a, r, q, tol, maxiter)
  % Método de Bairstow con impresión de iteraciones
  % a = vector de coeficientes (a0 + a1*x + ... + an*x^n)
  % r, q = valores iniciales
  % tol = tolerancia
  % maxiter = numero maximo de iteraciones

  n = length(a) - 1;
  roots = [];

  while n > 2
    iter = 0;
    dr = 1; dq = 1;

    fprintf("\n=== Buscando un par de raíces cuadráticas (grado %d) ===\n", n);
    fprintf("Iter\t\tr\t\tq\t\tdr\t\tdq\n");

    while ((abs(dr) > tol || abs(dq) > tol) && iter < maxiter)
      b = zeros(1, n+1);
      c = zeros(1, n+1);

      % b recurrence
      b(n+1) = a(n+1);
      b(n)   = a(n) + r*b(n+1);
      for i = n-1:-1:1
        b(i) = a(i) + r*b(i+1) + q*b(i+2);
      end

      % c recurrence
      c(n+1) = b(n+1);
      c(n)   = b(n) + r*c(n+1);
      for i = n-1:-1:1
        c(i) = b(i) + r*c(i+1) + q*c(i+2);
      end

      % sistema lineal para dr y dq
      D = c(3)*c(3) - c(2)*c(4);
      dr = (-b(2)*c(3) + b(1)*c(4)) / D;
      dq = (-b(1)*c(3) + b(2)*c(2)) / D;

      r = r + dr;
      q = q + dq;
      iter++;

      fprintf("%d\t\t%.6f\t%.6f\t%.6e\t%.6e\n", iter, r, q, dr, dq);
    endwhile

    % calcular raíces del cuadrático x^2 - r*x - q
    disc = r^2 + 4*q;
    root1 = (r + sqrt(disc))/2;
    root2 = (r - sqrt(disc))/2;
    roots = [roots, root1, root2];

    fprintf(">> Convergió en %d iteraciones. Raíces encontradas: %.6f , %.6f\n", iter, root1, root2);

    % deflación: nuevo polinomio con coef b
    a = b(3:end);
    n = length(a) - 1;
  endwhile

  % si queda un polinomio cuadrático
  if n == 2
    rfinal = -a(2)/a(3);
    qfinal = -a(1)/a(3);
    disc = rfinal^2 + 4*qfinal;
    root1 = (rfinal + sqrt(disc))/2;
    root2 = (rfinal - sqrt(disc))/2;
    roots = [roots, root1, root2];
    fprintf("\n>> Últimas raíces del cuadrático: %.6f , %.6f\n", root1, root2);
  elseif n == 1
    root = -a(1)/a(2);
    roots = [roots, root];
    fprintf("\n>> Última raíz lineal: %.6f\n", root);
  endif
endfunction

