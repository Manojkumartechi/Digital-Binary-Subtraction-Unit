(* top * ) module digital_binary_subtraction_unit(      // (*  top  *)=this is used to make it as module at the top level
  (* iopad_external_pin *) input wire a,
  (* iopad_external_pin *) input wire b,               //for the 3 bits we have used 3 push buttons as the inputs(a,b,c)
  (* iopad_external_pin *) input wire c,
  (* iopad_external_pin *) output wire difference,     // this will tell us about the difference produced after calculation
  (* iopad_external_pin *) output wire difference_en,  // the difference is shown by red led    
  (* iopad_external_pin *) output wire borrow,         // this will tell about the borrow genetrated after the calculation
  (* iopad_external_pin *) output wire borrow_en       // the borrow is shown with green led
  );

  assign difference_en = 1'b1;                         //  Output Enable (OE) signals allow you to dynamically 
  assign borrow_en = 1'b1;                             //  turn individual output pins on or off during operation

  assign difference=((~a) ^ (~b) ^ (~c));              // the negation is done due to the (active low) puch buttons.
  assign borrow= ((~(~a)) & (~b)) | ((~(~a) ^ (~b)) & (~c));

endmodule  
