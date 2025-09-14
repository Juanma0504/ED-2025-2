// ==============================
// Descripción con PRIMITIVAS
// ==============================
module funcion_primitivas (
    input A, B, C, D,
    output Y
);

    wire nA, nB, nC, nD;
    wire t1, t2, t3;

    // Negaciones
    not (nA, A);
    not (nB, B);
    not (nC, C);
    not (nD, D);

    // Productos
    and (t1, nA, nC);          // A'C'
    and (t2, A, nB, nD);       // AB'D'
    and (t3, nA, nB, C, nD);   // A'B'CD'

    // Suma (OR)
    or (Y, t1, t2, t3);

endmodule
