%{
Name: matched_g1
Purpose: Returns the matched filter impulse response given a pulse
shaping function.
Input: The pulse shaping function impulse response array.
Output: The matched filter impulse response.
%}
function matched_resp = match(imp_resp)
    matched_resp = flip(imp_resp);
    matched_resp = conj(matched_resp);
end