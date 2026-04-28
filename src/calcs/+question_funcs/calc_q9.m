%{
Name: calc_q9
Purpose: runs calculations for question 9.
Inputs:
 * match_hs: impulse response of half-sine matched filter
 * match_srrc: impulse response of SRRC matched filter
 * hs_bits: channel output for half-sine function
 * srrc_bits: channel output for srrc function
Outputs:
 * filtered_hs: output of matched filter for half-sine function.
 * filtered_srrc: output of matched filter for SRRC function.
%}
function [filtered_hs, filtered_srrc] = calc_q9( ...
    match_hs, match_srrc, hs_bits, srrc_bits)

    filtered_hs = conv(match_hs, hs_bits);
    filtered_srrc = conv(match_srrc, srrc_bits);
end