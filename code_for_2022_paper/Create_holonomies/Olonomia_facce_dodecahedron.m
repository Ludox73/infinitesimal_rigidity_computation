X=linspace(0.904494,0.92,10000);
Y=[];

gr=(1+sqrt(5))/2;



Punti_Dodecaedro=zeros(12,4);

Punti_Dodecaedro(1,:)=[0; 1; gr; 0];
Punti_Dodecaedro(2,:)=[0; -1; gr; 0];
Punti_Dodecaedro(3,:)=[0; 1; -gr; 0];
Punti_Dodecaedro(4,:)=[0; -1; -gr; 0];

Punti_Dodecaedro(5,:)=[gr; 0; 1; 0];
Punti_Dodecaedro(6,:)=[gr; 0; -1; 0];
Punti_Dodecaedro(7,:)=[-gr; 0; 1; 0];
Punti_Dodecaedro(8,:)=[-gr; 0; -1; 0];

Punti_Dodecaedro(9,:)=[1; gr; 0; 0];
Punti_Dodecaedro(10,:)=[-1; gr; 0; 0];
Punti_Dodecaedro(11,:)=[1; -gr; 0; 0];
Punti_Dodecaedro(12,:)=[-1; -gr; 0; 0];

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

for ind = 1
a=X(ind);

a=0.904494;

Punti_Dodecaedro=a*Punti_Dodecaedro/norm(Punti_Dodecaedro(1,:))*(2/sqrt(5)+0.1);

Vertici_in_H4=zeros(12,5);
Reflections_associated=zeros(5,5,12);
for k=1:12
    r=zeros(5,1);
    r(1:4)=Punti_Dodecaedro(k,:);
    w=Manda_in_H4(Punti_Dodecaedro(k,:))';
    Reflections_associated(:,:,k)=Rifl_vett_hyp(w);
%     w=Manda_in_H4(Punti_Dodecaedro(k,:))';
%     e=r+2*w;
%     Reflections_associated(:,:,k)=Riflessione_ortogonale_Associata_vettore_positivo(e);
end
h=norm(Reflections_associated(:,:,1)* Reflections_associated(:,:,5)* (Reflections_associated(:,:,5)* Reflections_associated(:,:,1))^-1 - eye(5));
Y(ind)=h;
end