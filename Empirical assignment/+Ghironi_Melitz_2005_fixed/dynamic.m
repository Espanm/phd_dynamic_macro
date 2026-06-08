function [residual, g1, g2, g3] = dynamic(y, x, params, steady_state, it_)
    T = NaN(50, 1);
    if nargout <= 1
        residual = Ghironi_Melitz_2005_fixed.dynamic_resid(T, y, x, params, steady_state, it_, true);
    elseif nargout == 2
        [residual, g1] = Ghironi_Melitz_2005_fixed.dynamic_resid_g1(T, y, x, params, steady_state, it_, true);
    elseif nargout == 3
        [residual, g1, g2] = Ghironi_Melitz_2005_fixed.dynamic_resid_g1_g2(T, y, x, params, steady_state, it_, true);
    else
        [residual, g1, g2, g3] = Ghironi_Melitz_2005_fixed.dynamic_resid_g1_g2_g3(T, y, x, params, steady_state, it_, true);
    end
end
