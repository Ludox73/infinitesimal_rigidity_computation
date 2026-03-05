passi=10000;
X=linspace(0.40824829044,0.40824829048,passi);
Y=[];

Punti_Ottaedro_b=zeros(8,4);

Punti_Ottaedro_b(1,:)=[1; 1; 1; 0];
Punti_Ottaedro_b(2,:)=[1; 1; -1; 0];
Punti_Ottaedro_b(4,:)=[1; -1; 1; 0];
Punti_Ottaedro_b(3,:)=[1; -1; -1; 0];
Punti_Ottaedro_b(5,:)=[-1; 1; 1; 0];
Punti_Ottaedro_b(6,:)=[-1; 1; -1; 0];
Punti_Ottaedro_b(8,:)=[-1; -1; 1; 0];
Punti_Ottaedro_b(7,:)=[-1; -1; -1; 0];

for ind = 1:1
% a=X(ind);
a=0.408248290463862

% 
% Punti_Ottaedro(1,:)=[cos(2*pi/8*1); sin(2*pi/8*1); 0; 0];
% Punti_Ottaedro(2,:)=[cos(2*pi/8*2); sin(2*pi/8*2); 0; 0];
% Punti_Ottaedro(3,:)=[cos(2*pi/8*3); sin(2*pi/8*3); 0; 0];
% Punti_Ottaedro(4,:)=[cos(2*pi/8*4); sin(2*pi/8*4); 0; 0];
% Punti_Ottaedro(5,:)=[cos(2*pi/8*5); sin(2*pi/8*5); 0; 0];
% Punti_Ottaedro(6,:)=[cos(2*pi/8*6); sin(2*pi/8*6); 0; 0];
% Punti_Ottaedro(7,:)=[cos(2*pi/8*7); sin(2*pi/8*7); 0; 0];
% Punti_Ottaedro(8,:)=[cos(2*pi/8*8); sin(2*pi/8*8); 0; 0];
% 
% Punti_Ottaedro(1,:)=[1; 0; 0; 0];
% Punti_Ottaedro(2,:)=[-1; 0; 0; 0];
% Punti_Ottaedro(3,:)=[0; 0; 1; 0];
% Punti_Ottaedro(4,:)=[0; 0; -1; 0];
% Punti_Ottaedro(5,:)=[0; 1; 0; 0];
% Punti_Ottaedro(6,:)=[0; -1; 0; 0];

Punti_Ottaedro=a*Punti_Ottaedro_b;

Vertici_in_H4=zeros(8,5);
Reflections_associated=zeros(5,5,8);
for k=1:8
    r=zeros(5,1);
    r(1:4)=Punti_Ottaedro(k,:);
    w=Manda_in_H4(Punti_Ottaedro(k,:))';
    Reflections_associated(:,:,k)=Rifl_vett_hyp(w);
end
h=norm(Reflections_associated(:,:,1)* Reflections_associated(:,:,2)* (Reflections_associated(:,:,2)* Reflections_associated(:,:,1))^-1 - eye(5));
Y(ind)=h;

end
% figure
% plot(X,Y.*(Y<10))

Reflections_associated_appo=zeros(4,4,8);

for index=1:8
M=Reflections_associated(:,:,index);
Reflections_associated_appo(:,:,index)=M([1,2,3,5],[1,2,3,5]);
end

Reflections_associated=Reflections_associated_appo;

M=zeros (8,8);
for k = 1:8
for h=1:8
if norm(Reflections_associated(:,:,h)* Reflections_associated(:,:,k)-Reflections_associated(:,:,k)* Reflections_associated(:,:,h))<10^-5
M(h,k)=1;
end
end
end
s=size(M);
M=M-diag(ones(1,s(1)));
M