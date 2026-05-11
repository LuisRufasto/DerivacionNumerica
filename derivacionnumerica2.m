% Datos proporcionados en la tabla
x = [1.5, 1.9, 2.1, 2.4, 2.6, 3.1];
f = [1.0628, 1.3961, 1.5432, 1.7349, 1.8423, 2.0397];

% Punto donde queremos calcular las derivadas
xq = 2.25;

fprintf('=== CÁLCULO DE DERIVADAS EN x = 2.25 ===\n\n');

% =========================================================================
% MÉTODO 1: Diferencia Central (Solo para la primera derivada)
% =========================================================================
% El punto 2.25 está en el medio de 2.1 y 2.4. La distancia h es 0.15.
h = 0.15;
f_mas_h = f(4);   % f(2.4) = 1.7349
f_menos_h = f(3); % f(2.1) = 1.5432

% Fórmula: f'(x) = (f(x+h) - f(x-h)) / (2h)
df1_central = (f_mas_h - f_menos_h) / (2 * h);

fprintf('► MÉTODO: Diferencia Central\n');
fprintf('  f''(2.25) aprox = %.4f\n\n', df1_central);

% =========================================================================
% MÉTODO 2: Interpolación Polinómica (Para ambas derivadas)
% =========================================================================
% Seleccionamos los 4 puntos más cercanos a 2.25 para hacer una 
% interpolación local con un polinomio cúbico (grado 3).
% Puntos elegidos: 1.9, 2.1, 2.4, 2.6 (índices del 2 al 5)

x_local = x(2:5);
f_local = f(2:5);

% polyfit encuentra los coeficientes del polinomio de grado 3
p = polyfit(x_local, f_local, 3);

% polyder calcula analíticamente la derivada del polinomio
dp = polyder(p);      % Coeficientes de la primera derivada
ddp = polyder(dp);    % Coeficientes de la segunda derivada

% polyval evalúa los polinomios resultantes en x = 2.25
df1_interp = polyval(dp, xq);
df2_interp = polyval(ddp, xq);

fprintf('► MÉTODO: Interpolación Polinómica Local (Grado 3)\n');
fprintf('  f''(2.25) aprox  = %.4f\n', df1_interp);
fprintf('  f''''(2.25) aprox = %.4f\n', df2_interp);