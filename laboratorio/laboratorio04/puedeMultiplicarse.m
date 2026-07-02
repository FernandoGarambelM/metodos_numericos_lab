function resultado = puedeMultiplicarse(A, B)
  [filasA, columnasA] = size(A);
  [filasB, columnasB] = size(B);

  if columnasA == filasB
    resultado = true;
    fprintf('Las matrices se pueden multiplicar.\n');
  else
    resultado = false;
    fprintf('Las matrices NO se pueden multiplicar.\n');
  end
end

