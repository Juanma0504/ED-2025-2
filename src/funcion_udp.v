// ==============================
// UDP: Definición con tabla de verdad
// ==============================
primitive funcion_udp (Y, A, B, C, D);
    output Y;
    input A, B, C, D;

    table
    // A B C D : Y
       0 0 0 0 : 1;  // m0
       0 0 0 1 : 1;  // m1
       0 0 1 0 : 1;  // m2
       0 1 0 0 : 1;  // m4
       0 1 0 1 : 1;  // m5
       1 0 0 0 : 1;  // m8
       1 0 1 0 : 1;  // m10
       ? ? ? ? : 0;  // todos los demás
    endtable
endprimitive
