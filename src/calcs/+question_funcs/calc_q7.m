%{
Name: calc_q7
Purpose: Performs calculations for question 7.
Inputs:
 * h1: channel output for half-sine pulse modulated bits
 * h2: channel output for SRRC pulse modulated bits
 * power: noise power
Outputs:
 * h1_noise: half-sine channel output with noise
 * h2_noise: srrc channel output with noise
%}
function [h1_noise, h2_noise] = calc_q7(h1, h2, power)
    import channel_funcs.*

    noise1 = gen_noise(h1, power);
    noise2 = gen_noise(h2, power);

    h1_noise = h1 + noise1;
    h2_noise = h2 + noise2;
end