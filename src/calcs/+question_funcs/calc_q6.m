%{
Name: calc_q6
Purpose: Performs calculations for question 6.
Inputs:
 * h: channel impulse response
 * g1: half-sine pulse modulated bits
 * g2: SRRC pulse modulated bits
Outputs:
 * h1: channel output for half-sine pulse modulated bits
 * h1: channel output for SRRC pulse modulated bits
%}
function [h1, h2] = calc_q6(h, g1, g2)
    import modulation_funcs.*

    h1 = conv(g1, h, "same");
    h2 = conv(g2, h, "same");
end