`timescale 1s/1s
module  Smart_Clock_tb ();

  reg           clk_tb;
  reg           rst_n_tb ;
  reg           Mode_Button_tb;
  reg           Set_Button_tb;
  wire  [1:0]   Digit_1_tb;
  wire  [3:0]   Digit_2_tb;
  wire  [3:0]   Digit_3_tb;
  wire  [3:0]   Digit_4_tb;
  wire          Alarm_flag_tb;
  integer       file;




parameter Clock_PERIOD = 1.0;



//clock

always #(Clock_PERIOD/2)  clk_tb = ~clk_tb ;

//instantiation
Smart_Clock  DUT (
            .clk(clk_tb),
            .rst_n(rst_n_tb),
            .Mode_Button(Mode_Button_tb),
            .Set_Button(Set_Button_tb),
            .Digit_1(Digit_1_tb),
            .Digit_2(Digit_2_tb),
            .Digit_3(Digit_3_tb),
            .Digit_4(Digit_4_tb),
            .Alarm_flag(Alarm_flag_tb)
);

  
  initial 
  begin
  file = $fopen("Outputs.txt", "w");
  $dumpfile("Smart_Clock_wave.vcd");   
  $dumpvars(0, Smart_Clock_tb);
  initialize() ;
  reset();

  $fdisplay(file, "============================Testing Time Keeping Mode=============================");

    //Test seconds
    second_delay();

    //Test minutes
    minute_delay();
    display();

    //Test tens minute
    tens_minute_delay();
    display();

    //Test hour
    hour_delay();
    display();

    //Test Tens hour
    tens_hour_delay();
    display();
    $fdisplay(file,"============================Time is advancing correctly!=============================");

    $fdisplay(file, "============================Entering Time Set Mode=============================");
    //Test mode 1
    take_inputs(1,0);
    second_delay();

    //Test set mode for digit 1
    take_inputs(0,1);
    second_delay();
    display();

    //return set to 0
    take_inputs(0,0);
    second_delay();

    //Test set mode for digit 1 2nd time
    take_inputs(0,1);
    second_delay();
    display();

    //return set to 0
    take_inputs(0,0);
    second_delay();

    //Test mode 2
    take_inputs(1,0);
    second_delay();
    display();

    //Test set mode for digit 2
    take_inputs(0,1);
    second_delay();
    display();

    //Test mode 3
    take_inputs(1,0);
    second_delay();
    display();

    //Test set mode for digit 3
    take_inputs(0,1);
    second_delay();
    display();

    //Test mode 4
    take_inputs(1,0);
    second_delay();
    display();

    //Test set mode for digit 4
    take_inputs(0,1);
    second_delay();
    take_inputs(0,0);
    second_delay();
    display();

    $fdisplay(file,"============================Time Setting is working correctly!=============================");


    $fdisplay(file,"============================Entering Alarm Mode=============================");
    //Test mode 3 "Alarm mode"
    take_inputs(1,0);
    second_delay();
    
    //Test set Alarm Mode digit 1
    take_inputs(0,1);
    second_delay();


    //Test set Alarm Mode digit 1
    take_inputs(0,0);
    second_delay();
    take_inputs(0,1);
    second_delay();


    //Test set Alarm Mode digit 2
    take_inputs(1,0);
    second_delay();
    take_inputs(0,1);
    second_delay();


    //Test set Alarm Mode digit 3
    take_inputs(1,0);
    second_delay();
    take_inputs(0,1);
    second_delay();

    //Test set Alarm Mode digit 4
    take_inputs(1,0);
    second_delay();
    take_inputs(0,1);
    second_delay();
    take_inputs(0,0);
      second_delay();
    display();
    $fdisplay(file,"============================Exiting Alarm Mode=============================");

    
    // to check the alarm flag
    //going to timekeeping mode 
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();



    tens_hour_delay();
    tens_hour_delay();
    hour_delay();
    hour_delay();
    tens_minute_delay();
    tens_minute_delay();
    tens_hour_delay();
    tens_hour_delay();
    minute_delay();
    minute_delay();
    minute_delay();
    minute_delay();
    minute_delay();
    minute_delay();
    minute_delay();
    Tens_second_delay();
    Tens_second_delay();
    Tens_second_delay();
    second_delay();
    second_delay();
    second_delay();
    second_delay();
    second_delay();
    second_delay();
    minute_delay();
    tens_minute_delay();
    tens_minute_delay();
    minute_delay();

    take_inputs(0,0);
    second_delay();
    take_inputs(0,1);
    second_delay();
        
    Tens_second_delay();
    take_inputs(0,0);
    second_delay();
    
  //transition to stopwatch mode
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    


  $fdisplay(file,"============================Entering Stopwatch Mode=============================");
    //stopwatch mode
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    display();

    take_inputs(0,1);
    second_delay();
    take_inputs(0,0);
    second_delay();
    $fdisplay(file, "Set is pressed , stopwatch is running");
    $fdisplay(file,"after ten minute delay");
    tens_minute_delay();
    display();

    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    $fdisplay(file,"Mode is pressed while running , split mode");
    display();

    minute_delay();
    display();
    minute_delay();
    display();
    take_inputs(1,0);
    second_delay();
    take_inputs(0,0);
    second_delay();
    $fdisplay(file," Mode is pressed again , exiting split mode");
    display();
    second_delay();
    display();
    second_delay();
    display();
    second_delay();

    take_inputs(0,1);
    second_delay();
    take_inputs(0,0);
    second_delay();
    $fdisplay(file,"Set button pressed , stopping stopwatch");
    display();


    //test reset in stopwatch
    take_inputs(1,1);
    second_delay();
    take_inputs(0,0);
    second_delay;
    $fdisplay(file,"Mode and Set are pressed together , resetting stopwatch");
    display();

    take_inputs(0,1);
    second_delay();
    take_inputs(0,0);
    second_delay();
    $fdisplay(file,"Set button pressed , starting stopwatch again");
    display();

    repeat(50) second_delay();
    display();

    take_inputs(0,1);
    second_delay();
    take_inputs(0,0);
    second_delay();
    $fdisplay(file,"Set button pressed , stopping stopwatch");
    display();


    
    $fdisplay(file,"============================Exiting Stopwatch Mode=============================");

    $fclose(file);
    $stop;
  end


  //tasks

  //initialize
  task initialize ;
  begin

    Mode_Button_tb = 'b0;
    Set_Button_tb  = 'b0;
    clk_tb         = 'b0;

  end
  endtask

  task reset ;
  begin
    rst_n_tb  = 'b1;
    #(Clock_PERIOD)
    rst_n_tb  = 'b0;
    #(Clock_PERIOD)
    rst_n_tb  = 'b1;
  end
  endtask

  //operation 

  task take_inputs(input Mode,Set);
      begin 
        Mode_Button_tb = Mode;
        Set_Button_tb  = Set;
        
      end
    endtask
  //Delays Tasks
  task second_delay ;
  begin
    @(posedge clk_tb);
  end
  endtask

  task Tens_second_delay ;
  begin
    repeat(10) @(posedge clk_tb);
  end
  endtask

  task minute_delay ;
  begin
    repeat(60) @(posedge clk_tb);
  end
  endtask

  task tens_minute_delay ;
  begin
    repeat(600) @(posedge clk_tb);
  end
  endtask

  task hour_delay ;
  begin
    repeat(3600) @(posedge clk_tb);
  end
  endtask

  task tens_hour_delay ;
  begin
    repeat(36000) @(posedge clk_tb);
  end
  endtask

  //display
  task display ;
  begin
    $fdisplay(file,"Time now %0d%0d:%0d%0d .",Digit_1_tb, Digit_2_tb , Digit_3_tb, Digit_4_tb);
  end
    
  endtask
  endmodule
