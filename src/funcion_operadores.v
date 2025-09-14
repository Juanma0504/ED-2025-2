// ==============================
// Descripción con OPERADORES
// ==============================
module funcion_operadores (
    input A, B, C, D,
    output Y
);

    assign Y = (~A & ~C) | (A & ~B & ~D) | (~A & ~B & C & ~D);

endmodule
