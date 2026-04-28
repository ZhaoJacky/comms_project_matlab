%{
Name: calc_q11
Purpose: runs calculations for question 11.
Inputs:
 * imp_zh: impulse response of zero-forcing equalizer
 * hs_bits: channel output for half-sine function
 * srrc_bits: channel output for srrc function
Outputs:
 * filtered_hs: output of zero-forcing equalizer for half-sine function.
 * filtered_srrc: output of zero-forcing equalizer for SRRC function.
%}
function [filtered_hs, filtered_srrc] = calc_q11( ...
    imp_zf, hs_bits, srrc_bits)

    filtered_hs = conv(imp_zf, hs_bits);
    filtered_srrc = conv(imp_zf, srrc_bits);
end