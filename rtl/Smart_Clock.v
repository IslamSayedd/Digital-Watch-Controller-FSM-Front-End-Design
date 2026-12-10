module Smart_Clock(

	input	wire			clk 		,
	input	wire			rst_n 		,
	input	wire			Mode_Button	,
	input 	wire			Set_Button	,

	output	reg		[1:0]	Digit_1		, // where the display is HH:MM digit 1 it the left most digit & digit 4 is the right most digit
	output	reg		[3:0]	Digit_2		,
	output 	reg		[3:0]	Digit_3		,
	output 	reg		[3:0]	Digit_4		,
	output	wire			Alarm_flag	

	);

reg 			alarm_set_flag 				;
reg 	[1:0]	alarm_Digit_1 				; 
reg 	[3:0]   alarm_Digit_2				;
reg 	[3:0] 	alarm_Digit_3				;
reg 	[3:0]	alarm_Digit_4				;
reg				start_stop_watch			;
reg 			past_set 					;
reg 			past_mode					;

reg		[1:0]	stop_watch_reg1			; 
reg		[3:0]	stop_watch_reg2			;
reg		[3:0]	stop_watch_reg3			;
reg		[3:0]	stop_watch_reg4			;
reg 				split					;



wire 	Set 		;
wire	MODE 		;
wire 	Alarm_match	;

reg 	[3:0]	seconds_counter        				;
reg 	[3:0]	tens_seconds_counter   				;
reg 	[3:0]	minutes_counter        				;
reg 	[3:0] 	tens_minutes_counter   				;
reg 	[3:0] 	hours_counter          				;
reg 	[1:0]	tens_hours_counter     				;
reg 	[3:0]	stop_watch_seconds_counter 			;
reg 	[3:0]	stop_watch_tens_seconds_counter 	;
reg 	[3:0]	stop_watch_minutes_counter 			;
reg 	[3:0]	stop_watch_tens_minutes_counter 	;



localparam 	TIME_KEEPING_MODE	=	'b0000	,
			SET_ALARM_DIGIT_1	= 	'b0001	,
			SET_ALARM_DIGIT_2	= 	'b0010	,
			SET_ALARM_DIGIT_3	= 	'b0011	,
			SET_ALARM_DIGIT_4	= 	'b0100	,
			STOP_WATCH_MODE		=	'b0101 	,
			SET_TIME_DIGIT_1	= 	'b0110	,
			SET_TIME_DIGIT_2	= 	'b0111	,
			SET_TIME_DIGIT_3	= 	'b1000	,
			SET_TIME_DIGIT_4	= 	'b1001	;
				

reg         [3:0]      current_state , 
                       next_state    ;	


///////////////////////////////////button pressing//////////////////////////////////////////

always@(posedge clk or negedge rst_n) 
	begin
		if(!rst_n)
			begin
				past_set <= 'b0;
  				past_mode <= 'b0;
			end
 	 	else
 	 		begin
 	 			past_set <= Set_Button;
  				past_mode <= Mode_Button;
  			end
	end  

assign Set = Set_Button && !past_set ;
assign MODE = Mode_Button && !past_mode;



//////////////////////////////state transiton////////////////////////////////////////                       		

always @(posedge clk or negedge rst_n) 
	begin
		if (!rst_n) 
			begin
				current_state 	<= 	TIME_KEEPING_MODE 	;		
			end	
		else 
			begin
				current_state <= next_state ;
			end
	end



///////////////////////// next state logic//////////////////////////////


always @(*)
	begin

		case(current_state) 

			TIME_KEEPING_MODE	:

									begin
										if (MODE)
											begin
												next_state 	=  	SET_ALARM_DIGIT_1		;
											end
										else 
											begin
												next_state 	= 	TIME_KEEPING_MODE 		;	
											end	
									end


			SET_ALARM_DIGIT_1	:
									begin
										if (MODE)
											begin
												next_state 	=  	SET_ALARM_DIGIT_2		;
											end
										else 
											begin
												next_state 	= 	SET_ALARM_DIGIT_1 		;	
											end		
									end

			SET_ALARM_DIGIT_2	:

									begin
										if (MODE)
											begin
												next_state 	=  	SET_ALARM_DIGIT_3		;
											end
										else 
											begin
												next_state 	= 	SET_ALARM_DIGIT_2 		;	
											end
									end
									
			SET_ALARM_DIGIT_3	:

									begin
										if (MODE)
											begin
												next_state 	=  	SET_ALARM_DIGIT_4		;
											end
										else 
											begin
												next_state 	= 	SET_ALARM_DIGIT_3 		;	
											end
									end


			SET_ALARM_DIGIT_4	:

									begin
										if (MODE)
											begin
												next_state 	=  	STOP_WATCH_MODE		;
											end
										else 
											begin
												next_state 	= 	SET_ALARM_DIGIT_4 		;	
											end
									end


			STOP_WATCH_MODE		:   // to start stop watch user has to push set button and to stop the stop watch user has to press the set button 
									begin
										if (MODE && !start_stop_watch && !Set)
											begin
												next_state 	=  	SET_ALARM_DIGIT_1		;
											end
										else 
											begin
												next_state 	= 	STOP_WATCH_MODE 		;	
											end								
									end															

			SET_TIME_DIGIT_1	:

									begin
										if (MODE)
											begin
												next_state 	=  	SET_TIME_DIGIT_2		;
											end
										else 
											begin
												next_state 	= 	SET_TIME_DIGIT_1 		;	
											end
									end

			SET_TIME_DIGIT_2	:

									begin
										if (MODE)
											begin
												next_state 	=  	SET_TIME_DIGIT_3		;
											end
										else 
											begin
												next_state 	= 	SET_TIME_DIGIT_2 		;	
											end									
									end

			SET_TIME_DIGIT_3	:

									begin
										if (MODE)
											begin
												next_state 	=  	SET_TIME_DIGIT_4		;
											end
										else 
											begin
												next_state 	= 	SET_TIME_DIGIT_3 		;	
											end
									end

			SET_TIME_DIGIT_4	:

									begin
										if (MODE)
											begin
												next_state 	=  	TIME_KEEPING_MODE		;
											end
										else 
											begin
												next_state 	= 	SET_TIME_DIGIT_4 		;	
											end			
									end


			default				:	
									begin
										next_state 	= 	TIME_KEEPING_MODE 		;
									end	

		endcase
	end



////////////////////////////////////////////////output logic/////////////////////////////////////////////

always @(*)
	begin

		case(current_state)

			TIME_KEEPING_MODE	:

									begin
										Digit_1 			=	tens_hours_counter		;
										Digit_2 			=	hours_counter 			;
										Digit_3 			=	tens_minutes_counter 	;
										Digit_4 			=	minutes_counter 		;
									end

			SET_ALARM_DIGIT_1	:
									begin
										Digit_1 			=	alarm_Digit_1		;
										Digit_2 			=	alarm_Digit_2 		;
										Digit_3 			=	alarm_Digit_3 		;
										Digit_4 			=	alarm_Digit_4 		;
									end

			SET_ALARM_DIGIT_2	:

									begin
										Digit_1 			=	alarm_Digit_1		;
										Digit_2 			=	alarm_Digit_2 		;
										Digit_3 			=	alarm_Digit_3 		;
										Digit_4 			=	alarm_Digit_4 		;
									end

			SET_ALARM_DIGIT_3	:

									begin
										Digit_1 			=	alarm_Digit_1		;
										Digit_2 			=	alarm_Digit_2 		;
										Digit_3 			=	alarm_Digit_3 		;
										Digit_4 			=	alarm_Digit_4 		;
									end

			SET_ALARM_DIGIT_4	:

									begin
										Digit_1 			=	alarm_Digit_1		;
										Digit_2 			=	alarm_Digit_2 		;
										Digit_3 			=	alarm_Digit_3 		;
										Digit_4 			=	alarm_Digit_4 		;
									end
									

			STOP_WATCH_MODE		:   // to start stop watch user has to push set button and to stop the stop watch user has to press the set button 
									begin

										if(split) 
											begin

												Digit_1 = stop_watch_reg1;
												Digit_2 = stop_watch_reg2;
												Digit_3 = stop_watch_reg3;
												Digit_4 = stop_watch_reg4;

											end
										else 
											begin

												Digit_1 = stop_watch_tens_minutes_counter 	;
												Digit_2 = stop_watch_minutes_counter 		;
												Digit_3 = stop_watch_tens_seconds_counter 	;
												Digit_4 = stop_watch_seconds_counter 		;
											end
	
									end
			SET_TIME_DIGIT_1	:

									begin
										Digit_1 			=	tens_hours_counter		;
										Digit_2 			=	hours_counter 			;
										Digit_3 			=	tens_minutes_counter 	;
										Digit_4 			=	minutes_counter 		;
									end


			SET_TIME_DIGIT_2	:

									begin
										Digit_1 			=	tens_hours_counter		;
										Digit_2 			=	hours_counter 			;
										Digit_3 			=	tens_minutes_counter 	;
										Digit_4 			=	minutes_counter 		;
									end

			SET_TIME_DIGIT_3	:
									begin
										Digit_1 			=	tens_hours_counter		;
										Digit_2 			=	hours_counter 			;
										Digit_3 			=	tens_minutes_counter 	;
										Digit_4 			=	minutes_counter 		;
									end

			SET_TIME_DIGIT_4	:

									begin
										Digit_1 			=	tens_hours_counter		;
										Digit_2 			=	hours_counter 			;
										Digit_3 			=	tens_minutes_counter 	;
										Digit_4 			=	minutes_counter 		;
									end



			default				:	
									begin
										
										Digit_1 	=	tens_hours_counter		;
										Digit_2 	=	hours_counter 			;
										Digit_3 	=	tens_minutes_counter 	;
										Digit_4 	=	minutes_counter 		;
									end	


		endcase
	end



//////////////////////////////////////////alarm set////////////////////////////////////

always @(posedge clk or negedge rst_n)
 	begin
 		if (!rst_n)
 			begin
 				alarm_Digit_1 						<=	'b0 				;
 				alarm_Digit_2 						<=	'b0 				;
 				alarm_Digit_3 						<=	'b0 				;
 				alarm_Digit_4 						<=	'b0 				;

 			end
 		else if (current_state == SET_ALARM_DIGIT_1 && Set && alarm_Digit_1 != 'd2 ) 
			begin
				alarm_Digit_1 	<= alarm_Digit_1 + 1'b1 ;	
			end
		else if ( current_state == SET_ALARM_DIGIT_1 && Set && alarm_Digit_1 == 'd2  )
			begin
				alarm_Digit_1 <= 'b0 ;
			end
		else if ( ( current_state == SET_ALARM_DIGIT_2 ) && ( (Set && alarm_Digit_2 == 'd9) || (Set && alarm_Digit_1 == 'd2 && alarm_Digit_2 == 'd3) ) )
			begin
				alarm_Digit_2 <= 'b0 ;	
			end
		else if ( current_state == SET_ALARM_DIGIT_2 && Set && alarm_Digit_2 != 'd9 )
			begin
				alarm_Digit_2 <= alarm_Digit_2 + 1'b1 ;	
			end	
		else if ( current_state == SET_ALARM_DIGIT_3 && Set && alarm_Digit_3 != 'd5 ) 
			begin
				alarm_Digit_3 <= alarm_Digit_3 + 1'b1 ;	
			end
		else if ( current_state == SET_ALARM_DIGIT_3 && Set && alarm_Digit_3 == 'd5  )
			begin
				alarm_Digit_3 <= 'b0 ;
			end	
		 else if ( current_state == SET_ALARM_DIGIT_4 && Set && alarm_Digit_4 != 'd9 ) 
			begin
				alarm_Digit_4 	<= alarm_Digit_4 + 1'b1 ;	
			end
		else if ( current_state == SET_ALARM_DIGIT_4 && Set && alarm_Digit_4 == 'd9  )
			begin
				alarm_Digit_4 	<= 'b0 ;
			end		

 	end

always @(posedge clk or negedge rst_n) 
	begin
		if (!rst_n) 
			begin
				alarm_set_flag 	<= 	'b0 	;		
			end
		else if ( Alarm_match && Set)
 			begin
 				alarm_set_flag 	<=	'b0 	;
 			end
 		else if ( Set && (current_state == SET_ALARM_DIGIT_1 || current_state == SET_ALARM_DIGIT_2 || current_state == SET_ALARM_DIGIT_3 || current_state == SET_ALARM_DIGIT_4 ) )
 			begin
 				alarm_set_flag 	<=	'b1 	;
 			end		
	end	

assign Alarm_match 	= alarm_set_flag && tens_hours_counter == alarm_Digit_1 && hours_counter == alarm_Digit_2 && tens_minutes_counter == alarm_Digit_3 && minutes_counter == alarm_Digit_4 ;
assign Alarm_flag 	=	alarm_set_flag && Alarm_match ; // lhd m el user y2flo


////////////////////////////////////clock generation ////////////////////////////////////////////////////

always @(posedge clk or negedge rst_n) 
	begin
		if (!rst_n)
 			begin	
 				seconds_counter 					<=	'b0 				;
 				tens_seconds_counter 				<=	'b0 				;
 				minutes_counter 					<=	'b0 				;
 				tens_minutes_counter 				<=	'b0 				;
 				hours_counter 						<=	'b0 				;
 				tens_hours_counter 					<=	'b0 				;
 			end	

		else if (current_state != SET_TIME_DIGIT_1 && current_state != SET_TIME_DIGIT_2 && current_state != SET_TIME_DIGIT_3 && current_state != SET_TIME_DIGIT_4 )
			begin
    			if (seconds_counter == 'd9) 
    				begin
        				seconds_counter <= 0;

			        	if (tens_seconds_counter == 'd5) 
        					begin
            					tens_seconds_counter <= 0;

            					if (minutes_counter == 'd9) 
            						begin
                						minutes_counter <= 0;

                						if (tens_minutes_counter == 'd5) 
                							begin
                    							tens_minutes_counter <= 0;

                    							if (tens_hours_counter == 'd2 && hours_counter == 'd3) 
                    								begin
                        								hours_counter      <= 0;
                        								tens_hours_counter <= 0;
													end 
												else 
													begin
                        								if (hours_counter == 'd9) 
                        									begin
                            									hours_counter <= 0;
                            									tens_hours_counter <= tens_hours_counter + 1;
                        									end 
                        								else 
                        									begin
                            									hours_counter <= hours_counter + 1;
                        									end
                    								end
                							end 
                						else 
                							begin
                    							tens_minutes_counter <= tens_minutes_counter + 1;
                							end
            						end 
            					else 
            						begin
                						minutes_counter <= minutes_counter + 1;
            						end
        					end 
        				else 
        					begin
            					tens_seconds_counter <= tens_seconds_counter + 1;
        					end
    				end 
    			else 
    				begin
        				seconds_counter <= seconds_counter + 1;
    				end
    		end	
		else if ( current_state == SET_TIME_DIGIT_1 &&  Set && tens_hours_counter != 'd2 )
 			begin
 				tens_hours_counter 	<= 	tens_hours_counter + 1'b1 	;
 			end
 		else if ( current_state == SET_TIME_DIGIT_1 && Set && tens_hours_counter == 'd2  )
			begin
				tens_hours_counter 	<= 	'b0 	;	
			end	
		else if ( (current_state == SET_TIME_DIGIT_2 ) && ( (Set && hours_counter == 'd9) || (Set && tens_hours_counter == 'd2 && hours_counter == 'd3) ) )
			begin
				hours_counter 	<= 	'b0 	;
			end
		else if (current_state == SET_TIME_DIGIT_2  && Set && hours_counter != 'd9 )
			begin
				hours_counter 	<=	hours_counter + 1'b1 	;	
			end		
		else if (current_state == SET_TIME_DIGIT_3 && Set && tens_minutes_counter != 'd5 ) 
			begin
				tens_minutes_counter 	<= tens_minutes_counter + 1'b1 	;
			end
		else if ( current_state == SET_TIME_DIGIT_3 && Set && tens_minutes_counter == 'd5  )
			begin
				tens_minutes_counter 	<= 	'b0 	;
			end	
		else if ( current_state == SET_TIME_DIGIT_4 && Set && minutes_counter != 'd9 ) 
			begin
				minutes_counter 	<= 	minutes_counter + 1'b1 	;
			end
		else if ( current_state == SET_TIME_DIGIT_4 && Set && minutes_counter == 'd9  )
			begin
				minutes_counter <= 	'b0 	;
			end 	
	end

////////////////////////////stop watch clock generation//////////////////////////////////

always @(posedge clk or negedge rst_n ) 
	begin
	if (!rst_n)
		begin
 			stop_watch_seconds_counter 			<=	'b0 				;
 			stop_watch_tens_seconds_counter 	<=	'b0 				;
 			stop_watch_minutes_counter 			<=	'b0 				;
 			stop_watch_tens_minutes_counter 	<=	'b0 				;
		end

	else if(current_state == STOP_WATCH_MODE && Set && MODE) 
		begin
			stop_watch_seconds_counter 			<=	'b0 				;
 			stop_watch_tens_seconds_counter 	<=	'b0 				;
 			stop_watch_minutes_counter 			<=	'b0 				;
 			stop_watch_tens_minutes_counter 	<=	'b0 				;
		end

	 else if (current_state == TIME_KEEPING_MODE)
 		begin
 			stop_watch_seconds_counter 			<=	'b0 				;
 			stop_watch_tens_seconds_counter 	<=	'b0 				;
 			stop_watch_minutes_counter 			<=	'b0 				;
 			stop_watch_tens_minutes_counter 	<=	'b0 				;
 		end

	else if ( current_state == STOP_WATCH_MODE && start_stop_watch )
		begin
    		if (stop_watch_seconds_counter == 'd9) 
    			begin
        			stop_watch_seconds_counter <= 0;

        			if (stop_watch_tens_seconds_counter == 'd5) 
        				begin
            				stop_watch_tens_seconds_counter <= 0;

            				if (stop_watch_minutes_counter == 'd9) 
            					begin
                					stop_watch_minutes_counter <= 0;

                					if (stop_watch_tens_minutes_counter == 'd5) 
                						begin
                    						stop_watch_tens_minutes_counter <= 0;
                    					end		
                    				else 
                						begin
                    						stop_watch_tens_minutes_counter <= stop_watch_tens_minutes_counter + 1;
                						end
            					end 
            				else 
            					begin
                					stop_watch_minutes_counter <= stop_watch_minutes_counter + 1;
            					end
        				end 
        			else 
        				begin
            				stop_watch_tens_seconds_counter <= stop_watch_tens_seconds_counter + 1;
        				end
    			end 
    		else 
    			begin
        			stop_watch_seconds_counter <= stop_watch_seconds_counter + 1;
    			end
 		end

	end	

always @(posedge clk or negedge rst_n) 
	begin
		if (!rst_n) 
			begin
			start_stop_watch					<=	'b0 				;
 			stop_watch_reg1 					<=	'b0 				;
 			stop_watch_reg2						<=	'b0 				;
 			stop_watch_reg3 					<=	'b0 				;
 			stop_watch_reg4						<=	'b0 				;	
 			split 								<=	'b0 				;

			end
		else if(current_state == STOP_WATCH_MODE && start_stop_watch && MODE)
			begin
				stop_watch_reg1  <= stop_watch_tens_minutes_counter;
				stop_watch_reg2  <= stop_watch_minutes_counter;
				stop_watch_reg3  <= stop_watch_tens_seconds_counter;
				stop_watch_reg4  <= stop_watch_seconds_counter;	
				split 					 <= !split;
			end	
		else if (Set && MODE && current_state == STOP_WATCH_MODE) 
			begin
				stop_watch_reg1 					<=	'b0 				;
 				stop_watch_reg2						<=	'b0 				;
 				stop_watch_reg3 					<=	'b0 				;
 				stop_watch_reg4						<=	'b0 				;	
 				split 								<=	'b0 				;
 				start_stop_watch					<=	'b0 				;

			end
		else if ( current_state == STOP_WATCH_MODE ) 
			begin
				start_stop_watch <= start_stop_watch ^ Set;
				if (split && MODE) begin
					split <= 'b0;
				end
			end

	end 


endmodule
