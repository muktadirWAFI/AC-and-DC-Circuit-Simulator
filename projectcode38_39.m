clc;
clear;
close all;

%Input the name of file
fileID = fopen("Actestckt.txt");
FM = textscan(fileID,'%s %s %s %s %s %s %s %s %s %s');
fclose(fileID);


ty=(FM{1,1}(1));


if strcmp(ty,'AC')
    fq=str2double(FM{1,2}(1));
end


n=str2double(FM{1,1}(2));

pr=str2double(FM{1,2}(2));

A=zeros(n+1,n+1);

%creating resiostor matrix
for i=1:pr

    x=str2double(FM{1,2}(2+i));
    y=str2double(FM{1,3}(2+i));
    z=str2double(FM{1,4}(2+i));

    if  A(x+1,y+1)>0
        A(x+1,y+1)=(A(x+1,y+1))^-1;

        A(x+1,y+1)=((A(x+1,y+1))+z)/((A(x+1,y+1))*z);
        A(y+1,x+1)= A(x+1,y+1);
    end
    if A(x+1,y+1)==0
        A(x+1,y+1)=z^-1;
        A(y+1,x+1)= A(x+1,y+1);
    end
end
%disp(A);
ind=0;
cap=0;
%L&c
if strcmp(ty,'AC')
    ind=str2double(FM{1,3}(2));
    for i=1:ind

        x=str2double(FM{1,2}(pr+2+i));

        y=str2double(FM{1,3}(pr+2+i));
        z=str2double(FM{1,4}(pr+2+i));

        z=complex(0,(2*pi*fq*z));
        if  A(x+1,y+1)>0
            A(x+1,y+1)=(A(x+1,y+1))^-1;

            A(x+1,y+1)=((A(x+1,y+1))+z)/((A(x+1,y+1))*z);
            A(y+1,x+1)= A(x+1,y+1);
        end
        if A(x+1,y+1)==0
            A(x+1,y+1)=z^-1;
            A(y+1,x+1)= A(x+1,y+1);
        end
    end
    cap=str2double(FM{1,4}(2));
    for i=1:cap
        x=str2double(FM{1,2}(pr+2+ind+i));

        y=str2double(FM{1,3}(pr+2+ind+i));
        z=str2double(FM{1,4}(pr+2+ind+i));

        z=complex(0,1/(2*pi*fq*z));
        if  A(x+1,y+1)>0
            A(x+1,y+1)=(A(x+1,y+1))^-1;

            A(x+1,y+1)=((A(x+1,y+1))+z)/((A(x+1,y+1))*z);
            A(y+1,x+1)= A(x+1,y+1);
        end
        if A(x+1,y+1)==0
            A(x+1,y+1)=z^-1;
            A(y+1,x+1)= A(x+1,y+1);
        end
    end

end
pr=pr+ind+cap+2;




B=zeros(n+1,n+1);
m=str2double(FM{1,5}(2));
V=zeros(m,3);

%creating independent voltage source matrix
for i=1:m
    x=str2double(FM{1,2}(pr+i));
    y=str2double(FM{1,3}(pr+i));
    z=str2double(FM{1,4}(pr+i));

    if strcmp(ty,'AC')
        ps=str2double(FM{1,5}(pr+i));
        B(x+1,y+1)=complex(z*cos(ps*pi/180),z*sin(ps*pi/180));
        B(y+1,x+1)=-1*B(x+1,y+1);
        V(i,1)=x;
        V(i,2)=y;
        V(i,3)=complex(z*cos(ps*pi/180),z*sin(ps*pi/180));
    else
        B(x+1,y+1)=z;
        B(y+1,x+1)=-1*B(x+1,y+1);
        V(i,1)=x;
        V(i,2)=y;
        V(i,3)=z;
    end

end
pr=pr+m;
%disp(B);

C=zeros(n+1,n+1);
p=str2double(FM{1,6}(2));

I=zeros(p,3);

%creating independent current source matrix
for i=1:p

    x=str2double(FM{1,2}(pr+i));
    y=str2double(FM{1,3}(pr+i));
    z=str2double(FM{1,4}(pr+i));

    if strcmp(ty,'AC')
        ps=str2double(FM{1,5}(pr+i));
        C(x+1,y+1)=complex(z*cos(ps*pi/180),z*sin(ps*pi/180));
        C(y+1,x+1)=-1*C(x+1,y+1);
        I(i,1)=x;
        I(i,2)=y;
        I(i,3)=complex(z*cos(ps*pi/180),z*sin(ps*pi/180));
    else
        C(x+1,y+1)=z;
        C(y+1,x+1)=-1*C(x+1,y+1);
        I(i,1)=x;
        I(i,2)=y;
        I(i,3)=z;
    end

end
%disp(C);
pr=pr+p;

%Voltage dependent voltage source
q=str2double(FM{1,7}(2));
DVVS=zeros(q,5);

for i=1:q
    x=str2double(FM{1,2}(pr+i));
    y=str2double(FM{1,3}(pr+i));
    z=str2double(FM{1,4}(pr+i));
    w=str2double(FM{1,5}(pr+i));
    t=str2double(FM{1,6}(pr+i));
    DVVS(i,1)=x;
    DVVS(i,2)=y;
    DVVS(i,3)=z;
    DVVS(i,4)=w;
    DVVS(i,5)=t;
end
pr=pr+q;
%disp(DVVS);

%Voltage dependent current source
r=str2double(FM{1,8}(2));
DVCS=zeros(r,5);

for i=1:r
    x=str2double(FM{1,2}(pr+i));
    y=str2double(FM{1,3}(pr+i));
    z=str2double(FM{1,4}(pr+i));
    w=str2double(FM{1,5}(pr+i));
    t=str2double(FM{1,6}(pr+i));
    DVCS(i,1)=x;
    DVCS(i,2)=y;
    DVCS(i,3)=z;
    DVCS(i,4)=w;
    DVCS(i,5)=t;
end
%disp(DVCS);
pr=pr+r;

%Current dependent current source
s=str2double(FM{1,9}(2));
CDCS=zeros(s,4);
for i=1:s
    x=str2double(FM{1,2}(pr+i));
    y=str2double(FM{1,3}(pr+i));
    z=str2double(FM{1,4}(pr+i));
    w=str2double(FM{1,5}(pr+i));

    CDCS(i,1)=x;
    CDCS(i,2)=y;
    CDCS(i,3)=z;
    CDCS(i,4)=w;
end
pr=pr+s;

%current dependent voltage source
o=str2double(FM{1,10}(2));
CDVS=zeros(o,4);
for i=1:o
    x=str2double(FM{1,2}(pr+i));
    y=str2double(FM{1,3}(pr+i));
    z=str2double(FM{1,4}(pr+i));
    w=str2double(FM{1,5}(pr+i));

    CDVS(i,1)=x;
    CDVS(i,2)=y;
    CDVS(i,3)=z;
    CDVS(i,4)=w;
end


%creating the augmanted matrix
x=n+m+q+r+s+o;
F=zeros(x,x);

for i=1:x
    for j=1:x
        if i<=n
            if j<=n
                if i==j
                    F(i,j)=sum(A(i+1,:));
                else
                    F(i,j)=-1*A(i+1,j+1);
                end
            end
        end
    end
end

%IV
for i=1:m
    if V(i,1)~=0
        F(n+i,V(i,1))=1;
        F(V(i,1),n+i)=-1;
    end
    if V(i,2)~=0
        F(n+i,V(i,2))=-1;
        F(V(i,2),n+i)=1;
    end
end
%VDVS
fl=n+m;
for i=1:q
    if DVVS(i,1)~=0
        F(fl+i,DVVS(i,1))=1;
        F(DVVS(i,1),fl+i)=-1;
    end
    if DVVS(i,2)~=0
        F(fl+i,DVVS(i,2))=-1;
        F(DVVS(i,2),fl+i)=1;
    end
    if DVVS(i,3)~=0
        F(fl+i,DVVS(i,3))= F(fl+i,DVVS(i,3))-1*DVVS(i,5);
    end
    if DVVS(i,4)~=0
        F(fl+i,DVVS(i,4))= F(fl+i,DVVS(i,4))+1*DVVS(i,5);
    end
end

%VDCS
fl=fl+q;
for i=1:r
    F(fl+i,fl+i)=1;
    if DVCS(i,3)~=0
        F(fl+1,DVCS(i,3))=-1*DVCS(i,5);
    end
    if DVCS(i,4)~=0
        F(fl+1,DVCS(i,4))=1*DVCS(i,5);
    end
    if DVCS(i,1)~=0
        F(DVCS(i,1),fl+i)=-1;
    end
    if DVCS(i,2)~=0
        F(DVCS(i,2),fl+i)=1;
    end
end

%CDCS
fl=fl+r;
for i=1:s
    F(fl+i,fl+i)=1;
    F(fl+i,n+CDCS(i,3))=-CDCS(i,4);

    if CDCS(i,1)~=0
        F(CDCS(i,1),fl+i)=-1;
    end
    if CDCS(i,2)~=0
        F(CDCS(i,2),fl+i)=1;
    end
end

%CDVS
fl=fl+s;
for i=1:o
    if CDVS(i,1)~=0
        F(fl+i,CDVS(i,1))=1;
        F(CDVS(i,1),fl+i)=-1;
    end

    if CDVS(i,2)~=0
        F(fl+i,CDVS(i,2))=-1;
        F(CDVS(i,2),fl+i)=1;

    end
    F(fl+i,n+CDVS(i,3))=-CDVS(i,4);
end

%disp(F);


E=zeros(n+m+q+r+s+o,1);
for k=1:n
    for h=1:p
        if I(h,1)==k
            E(k,1)=E(k,1)+I(h,3);
        end
        if I(h,2)==k
            E(k,1)=E(k,1)-I(h,3);
        end
    end
end
for k=1:m
    E(n+k,1)=V(k,3);
end
%disp(E);

Result=(F^-1)*E;

%disp(Result);

%Input the output file name

diary('output.txt');


for y=1:n
    fprintf('the voltage at node %d is=%f+(%f*i)\n',y,real(Result(y)),imag(Result(y)));
end




%measuring current & power through independent & dependent sources

if m~=0
    for i=n+1:n+m
        fprintf('the current across the %d th independent source is=%f+(%f*i)\n',i-n,real(Result(i)),imag(Result(i)));
    end
end

if q~=0
    for i=n+m+1:n+m+q
        fprintf('the current across the %d th voltage dependent voltage source is=%f+(%f*i)\n',i-n-m,real(Result(i)),imag(Result(i)));
    end
end

if r~=0
    for i=n+m+q+1:n+m+q+r
        fprintf('the current across the %d th voltage dependent current source is=%f+(%f*i)\n',i-n-m-q,real(Result(i)),imag(Result(i)));
    end
end

if s~=0
    for i=n+m+q+r+1:n+m+q+r+s
        fprintf('the current across the %d th current dependent current source is=%f+(%f*i)\n',i-n-m-q-r,real(Result(i)),imag(Result(i)));
    end
end

if o~=0
    for i=n+m+q+r+s+1:n+m+q+r+s+o
        fprintf('the current across the %d th current dependent voltage source is=%f+(%f*i)\n',i-n-m-q-r-s,real(Result(i)),imag(Result(i)));
    end
end



%measuring current & power through impedences

for y=1:n
    u=Result(y)*A(y+1,1);
    u1=Result(y)*u;
    if A(y+1,1)~=0
        fprintf('current through node %d and 0 is=%f+(%f*i)\n',y,real(u),imag(u));
        fprintf('power between node %d and 0 is=%f+(%f*i)\n',y,real(u1),imag(u1));
    end
end



for y=1:n
    for h=1:n-1
        u=(Result(y)-Result(h+1))*A(y+1,h+2);
        u1=(Result(y)-Result(h+1))*u;
        if abs(u)~=0
            fprintf('current through node %d and %d is=%f+(%f*i)\n',y,h+1,real(u),imag(u));
            fprintf('power between node %d and 0 is=%f+(%f*i)\n',y,real(u1),imag(u1));
        end
    end
end

%plotting phasor diagram


if strcmp(ty,'AC')
    for v=1:n
        p2=Result(v)-0;
        p3=p2*A(v+1,1);
        plot([0 real(p2)],[0 imag(p2)],'r','linewidth',2);
        hold on
        plot([0 real(p3)],[0 imag(p3)],'b','linewidth',2);
    end
end

for v=1:n
    for h=1:n
        if v~=h
            p2=Result(v)-Result(h);
            p3=p2*A(v+1,h+1);
            plot([0 real(p2)],[0 imag(p2)],'r','linewidth',2);
            hold on
            plot([0 real(p3)],[0 imag(p3)],'b','linewidth',2);
        end
    end
end

grid on;
xlabel('Real Axis');
ylabel('Imaginary Axis');
title('Phasor Diagram');





