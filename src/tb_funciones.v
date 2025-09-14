`timescale 1ns/1ps

module tb_funciones;

  // Entradas
  reg A, B, C, D;

  // Salidas
  wire Y_primitivas;
  wire Y_operadores;
  wire Y_udp;

  // Instancias de los tres módulos
  funcion_primitivas uut1 (
    .A(A), .B(B), .C(C), .D(D),
    .Y(Y_primitivas)
  );

  funcion_operadores uut2 (
    .A(A), .B(B), .C(C), .D(D),
    .Y(Y_operadores)
  );

  funcion_udp uut3 (
    .A(A), .B(B), .C(C), .D(D),
    .Y(Y_udp)
  );

  // Proceso de simulación
  initial begin
    $display("A B C D | Primitivas Operadores UDP");
    $display("-------------------------------");

    // Prueba de 4 combinaciones de ejemplo
    A=0; B=0; C=0; D=0; #10;
    $display("%b %b %b %b |     %b         %b        %b", A,B,C,D,Y_primitivas,Y_operadores,Y_udp);

    A=0; B=1; C=1; D=0; #10;
    $display("%b %b %b %b |     %b         %b        %b", A,B,C,D,Y_primitivas,Y_operadores,Y_udp);

    A=1; B=0; C=1; D=1; #10;
    $display("%b %b %b %b |     %b         %b        %b", A,B,C,D,Y_primitivas,Y_operadores,Y_udp);

    A=1; B=1; C=0; D=1; #10;
    $display("%b %b %b %b |     %b         %b        %b", A,B,C,D,Y_primitivas,Y_operadores,Y_udp);

    $finish; // Terminar simulación
  end

endmodule
