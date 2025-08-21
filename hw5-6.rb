use_bpm 60
use_synth :piano
PATTERN = [0, 1, 2, 3, 2, 1, 3, 0]


define :play_bar do |voicing, rate=0.25|
  2.times do
    PATTERN.each do |i|
      idx = i % voicing.length
      n = voicing[idx]
      play n, sustain: rate*0.9, release: 0, amp: 1.0
      sleep rate
    end
  end
end

bars = [
  [:c3, :e3, :g3, :c4],     #C
  [:d3, :f3, :a3, :d4],     #Dm
  [:g2, :d3, :g3, :b3],     #G7
  [:e3, :g3, :c4, :e4],     #C/E
  [:f3, :a3, :c4, :f4],     #F
  [:d3, :f3, :a3, :c4],     #Dm7
  [:g2, :f3, :g3, :b3],     #G7
  [:c3, :e3, :g3, :c4],     #C
  [:a2, :e3, :a3, :c4],     #Am
  [:d3, :fs3, :a3, :c4],    #D7
  [:g2, :f3, :g3, :b3],     #G7
  [:c3, :e3, :g3, :c4],     #C
]

with_fx :reverb, room: 0.7, mix: 0.4 do
  bars.each do |v|
    play_bar v, 0.25
  end
end


