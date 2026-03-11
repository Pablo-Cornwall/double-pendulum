
%simulates a double pendulum
clear
figure
hold on
stop=1;
m1=1; m2=1; r1=2; r2=2; g=9.8; dt=0.01;
O1=pi; O2=pi/2; Ot1=0; Ot2=0; Ott1=0; Ott2=0;

xlim([-5 5]); ylim([-5 5]);

%main loop
while stop==1
    
    phi=O2-O1;
    
    %my eqs
    %Ott1=Ot1*Ot2/tan(phi)-g*sin(O2)/(r1*cos(phi))-Ot1*tan(phi)*(Ot2-Ot1);
    %Ott2=-r1*Ot1*Ot2*sin(phi)/r2+g*sin(O2)/r2-r1*Ott1*cos(phi)/r2+r1*Ot1*sin(phi)*(Ot2-Ot1);
    
    Ott1=(-g*(2*m1+m2)*sin(O1)-m2*g*sin(O1-2*O2)-2*m2*sin(O1-O2)*(r2*Ot2^2+r1*Ot1^2*cos(O1-O2)))/(r1*(2*m1+m2-m2*cos(2*(O1-O2))));
    Ott2=2*sin(O1-O2)*(r1*Ot1^2*(m1+m2)+g*(m1+m2)*cos(O1)+r2*Ot2^2*m2*cos(O1-O2))/(r2*(2*m1+m2-m2*cos(2*(O1-O2))));

    Ot1=Ot1+Ott1*dt;
    O1=O1+Ot1*dt;
    Ot2=Ot2+Ott2*dt;
    O2=O2+Ot2*dt;
    
    x1=r1*sin(O1); x2=x1+r2*sin(O2);
    y1=-r1*cos(O1); y2=y1-r2*cos(O2);
    
    cla
    plot(x1,y1,'bo')
    plot(x2,y2,'ro')
    plot([0 x1],[0 y1],'b-');
    plot([x1 x2],[y1 y2],'r-');

    pause(dt)

end