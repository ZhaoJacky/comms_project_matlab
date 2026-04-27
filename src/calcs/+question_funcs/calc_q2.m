%{
Name: calc_q2
Purpose: Performs calculations for question 2.
Inputs:
 * T: bit duration [s]
 * bits: array of sent bits
 * x1: impulse response for half-sine pulse [V]
 * x2: impulse response for SRRC pulse [V]
Outputs:
 * t1: time array for half-sine pulse modulation
 * g1: half-sine pulse modulated bits
 * t1: time array for SRRC pulse modulation
 * g1: SRRC pulse modulated bits
%}
function [t1, g1, t2, g2] = calc_q2(T, bits, x1, x2)
    import modulation_funcs.*

    % generate and modulate random bits
    [t1, g1] = mod_hs(x1, bits, T);
    [t2, g2] = mod_srrc(x2, bits, T);
end