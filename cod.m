close all;
% Parametros
rng(1);                 % reproducibilidad
mu = 0; 
b  = 1;
n  = 1000; 
N  = 10000;

% n muestras laplace 
U  = rand(n,1);
X  = mu - b*sign(U-0.5) .* log(1 - 2*abs(U-0.5));

% histograma normalizado y pdf teorica
f1 = figure;
histogram(X, 60, 'Normalization','pdf'); hold on;
x_plot  = linspace(min(X), max(X), 400);
pdf_lap = (1/(2*b)) * exp(-abs(x_plot - mu)/b);
plot(x_plot, pdf_lap, 'r-', 'LineWidth', 2);
title('Histograma de X \sim Laplace(\mu=0, b=1) con pdf teórica');
xlabel('x'); ylabel('Densidad');
grid on; hold off;

% Guardamos la figura 1
saveas(f1, 'histograma_laplace.png');

% matriz n x N de muestras i.i.d.
U_M = rand(n, N);
M   = mu - b*sign(U_M-0.5) .* log(1 - 2*abs(U_M-0.5));

% sumamos a lo largo de las variables (por fila)
% n sumas de N variables
sums_along_vars = sum(M, 2);   % tamaño n x 1
f2 = figure;
histogram(sums_along_vars, 100, 'Normalization','pdf'); hold on;
muC   = N*mu;
sigC  = sqrt(N*2*b^2);
xc    = linspace(min(sums_along_vars), max(sums_along_vars), 400);
plot(xc, normpdf(xc, muC, sigC), 'r-', 'LineWidth', 2);
title(sprintf('Suma a lo largo de las variables (por fila): N=%d', N));
xlabel('Suma por fila'); ylabel('Densidad');
grid on; hold off;

% Guardamos la figura 2
saveas(f2, 'suma_por_filas.png');

% E) Sumar a lo largo de las realizaciones (por columna) 
% N sumas de n realizaciones
sums_along_realizations = sum(M, 1);   % tamaño 1 x N
f3 = figure;
histogram(sums_along_realizations, 100, 'Normalization','pdf'); hold on;
muE  = n*mu;
sigE = sqrt(n*2*b^2);
xe   = linspace(min(sums_along_realizations), max(sums_along_realizations), 400);
plot(xe, normpdf(xe, muE, sigE), 'r-', 'LineWidth', 2);
title(sprintf('Suma a lo largo de las realizaciones (por columna): n=%d', n));
xlabel('Suma por columna'); ylabel('Densidad');
grid on; hold off;

% Guardamos la figura 3
saveas(f3, 'suma_por_columnas.png');
