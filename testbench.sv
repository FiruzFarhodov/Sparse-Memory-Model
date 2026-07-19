module memorymodel;
  int fruits [string];
  
  function void read (string keyword);
      if(fruits.exists(keyword))
        $display("%s costs:%d dollars",keyword,fruits[keyword]); 
      else
        $display("DNE");
    endfunction 
    
  function void write (string keyword, int value_held);
      fruits[keyword] = value_held; 
    endfunction    
  
  initial begin
    write("Bacon", 5);
    read("Bacon"); // will print out Bacon costs: 5 dollars
    #1
    read("Popcorn"); // will print out DNE since it doesn't exist
    
    write("Cheese", 7); // adding another tag
    
    foreach(fruits[i]) begin
      $display(i, fruits[i]);  // will print each string, value
    end
    
    $display("Total tags allocated in memory :%d", fruits.num()); // will print 2, bacon and cheese
    
    
  end
  
endmodule
