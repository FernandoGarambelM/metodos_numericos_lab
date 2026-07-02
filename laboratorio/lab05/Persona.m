classdef Persona
  properties
    nombre;
    edad;
  end

  methods
    % Constructor
    function obj = Persona(nombre, edad)
      obj.nombre = nombre;
      obj.edad = edad;
    end

    % Nuevo método: sumar iterativamente desde 0 hasta la edad
    function total = sumariteracion(obj)
      total = 0;
      for i = 0:obj.edad
        total = total + i;
      endfor
    end
  end
end

