function dxdt = motor(t, x, Ra, La, Ke, Kt, b, J, va)
  
    dia_dt = (1/La) * (va - Ra*x(1) - Ke*x(2));
    domega_dt = (1/J) * (Kt*x(1) - b*x(2));
    
    dxdt = [dia_dt; domega_dt];
end