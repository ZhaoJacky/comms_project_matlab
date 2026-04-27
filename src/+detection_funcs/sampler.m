%{
Name: sampler
Purpose: Samples the equalizer output to prepare for bit detection.
Inputs:
 * mmse1: mmse equalizer output for half-sine function
 * mmse2: mmse equalizer output for srrc function
Outputs:
 * sampled_output1: sampled mmse equalizer output for half-sine function
 * sampled_output2: sampled mmse equalizer output for srrc function
%}
function [sampled_output1, sampled_output2] = sampler(mmse1, mmse2, T, Fs)
    sampled_output1 = mmse1(1:T*Fs:end);
    sampled_output2 = mmse2(1:T*Fs:end);
    % sampled_output1 = sampled_output1(2:end); % offset=1 1 bit delay
    % sampled_output2 = sampled_output2(7:end); % offset=6 which is 6 bit delay
    sampled_output1 = sampled_output1(:).';
    sampled_output2 = sampled_output2(:).';
    % disp(sampled_output1)
    % disp(sampled_output2)
end