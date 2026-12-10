onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group CLK -color Yellow /Smart_Clock_tb/clk_tb
add wave -noupdate -expand -group OUTPUTS -color Cyan -radix unsigned /Smart_Clock_tb/Digit_1_tb
add wave -noupdate -expand -group OUTPUTS -color Cyan -radix unsigned /Smart_Clock_tb/Digit_2_tb
add wave -noupdate -expand -group OUTPUTS -color Cyan -radix unsigned /Smart_Clock_tb/Digit_3_tb
add wave -noupdate -expand -group OUTPUTS -color Cyan -radix unsigned /Smart_Clock_tb/Digit_4_tb
add wave -noupdate -expand -group OUTPUTS -color Cyan -format Literal /Smart_Clock_tb/Alarm_flag_tb
add wave -noupdate -expand -group STATE -color Orange /Smart_Clock_tb/DUT/current_state
add wave -noupdate -expand -group STATE -color Orange /Smart_Clock_tb/DUT/next_state
add wave -noupdate -expand -group SET -color {Medium Orchid} -format Literal /Smart_Clock_tb/Set_Button_tb
add wave -noupdate -expand -group SET -color {Medium Orchid} -format Literal /Smart_Clock_tb/DUT/past_set
add wave -noupdate -expand -group SET -color {Medium Orchid} -format Literal /Smart_Clock_tb/DUT/Set
add wave -noupdate -expand -group MODE -color Green -format Literal /Smart_Clock_tb/Mode_Button_tb
add wave -noupdate -expand -group MODE -color Green -format Literal /Smart_Clock_tb/DUT/past_mode
add wave -noupdate -expand -group MODE -color Green -format Literal /Smart_Clock_tb/DUT/MODE
add wave -noupdate -expand -group ALARM -color White -radix unsigned /Smart_Clock_tb/DUT/alarm_Digit_1
add wave -noupdate -expand -group ALARM -color White -radix unsigned /Smart_Clock_tb/DUT/alarm_Digit_2
add wave -noupdate -expand -group ALARM -color White -radix unsigned /Smart_Clock_tb/DUT/alarm_Digit_3
add wave -noupdate -expand -group ALARM -color White -radix unsigned /Smart_Clock_tb/DUT/alarm_Digit_4
add wave -noupdate -expand -group ALARM -color White -format Literal /Smart_Clock_tb/DUT/alarm_set_flag
add wave -noupdate -expand -group ALARM -color White -format Literal /Smart_Clock_tb/DUT/Alarm_flag
add wave -noupdate -expand -group HH:MM:SS -color {Violet Red} -radix unsigned /Smart_Clock_tb/DUT/seconds_counter
add wave -noupdate -expand -group HH:MM:SS -color {Violet Red} -radix unsigned /Smart_Clock_tb/DUT/tens_seconds_counter
add wave -noupdate -expand -group HH:MM:SS -color {Violet Red} -radix unsigned /Smart_Clock_tb/DUT/minutes_counter
add wave -noupdate -expand -group HH:MM:SS -color {Violet Red} -radix unsigned /Smart_Clock_tb/DUT/tens_minutes_counter
add wave -noupdate -expand -group HH:MM:SS -color {Violet Red} -radix unsigned /Smart_Clock_tb/DUT/hours_counter
add wave -noupdate -expand -group HH:MM:SS -color {Violet Red} -radix unsigned /Smart_Clock_tb/DUT/tens_hours_counter
add wave -noupdate -expand -group StopWatch -color {Blue Violet} -format Literal /Smart_Clock_tb/DUT/start_stop_watch
add wave -noupdate -expand -group StopWatch -color {Blue Violet} -radix unsigned /Smart_Clock_tb/DUT/stop_watch_seconds_counter
add wave -noupdate -expand -group StopWatch -color {Blue Violet} -radix unsigned /Smart_Clock_tb/DUT/stop_watch_tens_seconds_counter
add wave -noupdate -expand -group StopWatch -color {Blue Violet} -radix unsigned /Smart_Clock_tb/DUT/stop_watch_minutes_counter
add wave -noupdate -expand -group StopWatch -color {Blue Violet} -radix unsigned /Smart_Clock_tb/DUT/stop_watch_tens_minutes_counter
add wave -noupdate -expand -group StopWatch /Smart_Clock_tb/DUT/stop_watch_reg1
add wave -noupdate -expand -group StopWatch /Smart_Clock_tb/DUT/stop_watch_reg2
add wave -noupdate -expand -group StopWatch /Smart_Clock_tb/DUT/stop_watch_reg3
add wave -noupdate -expand -group StopWatch /Smart_Clock_tb/DUT/stop_watch_reg4
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {403440 ms} 0}
quietly wave cursor active 1
configure wave -namecolwidth 207
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ms
update
WaveRestoreZoom {403352 ms} {403492 ms}
