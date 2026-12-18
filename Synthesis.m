bpm = 80; 
beat_per_second = bpm/60 ;
seconds_per_beat = 1/beat_per_second ;
seconds_per_pulse = seconds_per_beat/4;

fs = 11025; 

maxDur = 0; 

for k = 1:length(theVoices) 
    kmaxVal = max(theVoices(k).startPulses + theVoices(k).durations);
    if kmaxVal > maxDur
        maxDur = kmaxVal;
    end    
end

maxDurSec = (maxDur + 8 )*seconds_per_pulse ; 
 
tt = 0:1/fs:maxDurSec ;

xx = zeros(1, length(tt)) ;

voiceAmps = [ 1 0.85 0.75];

for m = 1:length(theVoices)
        for n = 1:length(theVoices(m).noteNumbers)

            keynum = theVoices(m).noteNumbers(n);
            start_pulse = theVoices(m).startPulses(n);
            dur_pulses = theVoices(m).durations(n);


            dur_sec= seconds_per_pulse * dur_pulses;
            start_sec = seconds_per_pulse * (start_pulse - 1);
            
            tone = key2noteENV(voiceAmps(m), keynum, dur_sec);

            n1 = round(start_sec * fs) + 1 ; 
            n2 = n1 + length(tone) -1; 

            xx(n1:n2) = xx( n1:n2 ) + tone; 
        end 
end


soundsc(xx, fs) ;

xx_norm = xx / max(abs(xx));
audiowrite('Fugue2_Synthesis.wav', xx_norm, fs);