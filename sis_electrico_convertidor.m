function dx= sis_electrico_convertidor(t,x);
L=2e-3;
R= 10;
C= 10e-6;
Uin=32;

D=0.40;
f=100e3;
T=1/f;

d = D * (mod(t, T) < T);

iL = x(1);
Vc = x(2);

dx = zeros(2,1);

dx(1) = (-1/L) * Vc + (Uin/L) * d;          
dx(2) = (1/C)  * iL - (1/(R*C)) * Vc;      
end