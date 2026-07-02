function [hist, x] = fixed_point_relax(x0, alpha, tol, maxit)
    if nargin<2, alpha=0.05; end
    if nargin<3, tol=1e-8; end
    if nargin<4, maxit=500; end
    x = x0(:);
    hist = [];
    for k=1:maxit
        x1 = x(1); x2 = x(2);
        f1 = x1^2 + x1*x2 - 10;
        f2 = x2 + 3*x1*x2^2 - 57;
        dx = -alpha * [f1; f2];
        x_new = x + dx;
        norm_dx = norm(dx);
        norm_xnew = norm(x_new);
        hist = [hist; k-1, x(1), x(2), f1, f2, dx(1), dx(2), norm_dx, norm_dx/(norm_xnew+eps)];
        x = x_new;
        if norm_dx/(norm_xnew+eps) < tol, break; end
    end
end

% Uso:
% [hist, x_final] = fixed_point_relax([1.5;3.5], 0.05, 1e-8, 500)

