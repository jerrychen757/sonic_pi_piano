use_bpm 60
use_synth :piano 

define :play_bar_notes do |notes, rate=0.25|
  notes.each do |n|
    play n, sustain: rate*0.9, release: 0, amp: 1.0
    sleep rate
  end
end

bar1  = [:c4,:e4,:g4,:c5,:e4,:g4,:c5,:e5,:c4,:e4,:g4,:c5,:e4,:g4,:c5,:e5]
bar2  = [:d4,:a4,:d5,:f5,:a4,:d5,:f5,:a5,:d4,:a4,:d5,:f5,:a4,:d5,:f5,:a5]
bar3  = [:g3,:d4,:g4,:b4,:d4,:g4,:b4,:d5,:g3,:d4,:g4,:b4,:d4,:g4,:b4,:d5]
bar4  = [:c4,:e4,:g4,:c5,:e4,:g4,:c5,:e5,:c4,:e4,:g4,:c5,:e4,:g4,:c5,:e5]
bar5  = [:f3,:c4,:f4,:a4,:c4,:f4,:a4,:c5,:f3,:c4,:f4,:a4,:c4,:f4,:a4,:c5]
bar6  = [:d4,:f4,:a4,:d5,:f4,:a4,:d5,:f5,:d4,:f4,:a4,:d5,:f4,:a4,:d5,:f5]
bar7  = [:g3,:d4,:g4,:b4,:d4,:g4,:b4,:d5,:g3,:d4,:g4,:b4,:d4,:g4,:b4,:d5]
bar8  = [:c4,:e4,:g4,:c5,:e4,:g4,:c5,:e5,:c4,:e4,:g4,:c5,:e4,:g4,:c5,:e5]
bar9  = [:a3,:e4,:a4,:c5,:e4,:a4,:c5,:e5,:a3,:e4,:a4,:c5,:e4,:a4,:c5,:e5]
bar10 = [:d4,:fs4,:a4,:c5,:fs4,:a4,:c5,:fs5,:d4,:fs4,:a4,:c5,:fs4,:a4,:c5,:fs5]
bar11 = [:g3,:d4,:g4,:b4,:f4,:g4,:b4,:d5,:g3,:d4,:g4,:b4,:f4,:g4,:b4,:d5]

[bar1,bar2,bar3,bar4,bar5,bar6,bar7,bar8,bar9,bar10,bar11].each do |bar|
  play_bar_notes(bar, 0.25)
end
