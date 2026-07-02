function verificarNumero(x)
  if x < 0
    fprintf('Número negativo. Saliendo de la función...\n');
    return; % Se detiene la función aquí
  end
  fprintf('El número es positivo: %g\n', x);
end

