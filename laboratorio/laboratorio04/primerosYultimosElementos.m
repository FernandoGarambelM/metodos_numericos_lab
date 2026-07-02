function primerosYultimosElementos(M)
  [filas, columnas] = size(M);
  fprintf('El tamaño de la matriz es: %i filas y %i columnas\n', filas, columnas);

  primerElemento = M(1,1);
  ultimoElemento = M(filas, columnas);

  fprintf('El primer elemento es: %g\n', primerElemento);
  fprintf('El último elemento es: %g\n', ultimoElemento);
end

