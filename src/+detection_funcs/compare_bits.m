%{
Name: compare_bits
Purpose: Compares sent and received bits.
Inputs:
 * sent_bits: the bit array that was sent
 * received_bits1: the bit array that was received for hs pulse
Outputs:
 * 
%}
function [num_correct1, num_correct2] = compare_bits(sent_bits, recieved_bits1, recieved_bits2)
    mask1 = sent_bits == recieved_bits1;
    mask2 = sent_bits == recieved_bits2;

    num_correct1 = sum(mask1);
    num_correct2 = sum(mask2);
end