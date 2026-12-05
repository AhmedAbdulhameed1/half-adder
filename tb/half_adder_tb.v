module half_adder_tb;
  reg a, b;
  wire sum, carry;
  integer i, errors;
  half_adder dut (.a(a), .b(b), .sum(sum), .carry(carry));
  initial begin
    errors = 0;
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i; #1;
      if (sum !== (a ^ b) || carry !== (a & b)) begin
        $display("FAIL: a=%b b=%b sum=%b carry=%b", a, b, sum, carry);
        errors = errors + 1;
      end
    end
    if (errors == 0) $display("PASS: all cases");
    $finish;
  end
endmodule
