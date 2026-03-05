a=2;

% Questo l'ordine controllato a mano dal disegno nella corrispondenza tra i
% vertici e quelli del nostro disegno:
% [20;13;9;1;5;22;21;7;3;11;15;23;17;4;8;16;12;18;19;10;14;6;2;24]

Punti_24_Cella=zeros(24,4);
Punti_24_Cella(24,:)=[a;a;0;0];
Punti_24_Cella(23,:)=[a;0;a;0];
Punti_24_Cella(22,:)=[a;0;0;a];
Punti_24_Cella(18,:)=[0;a;a;0];
Punti_24_Cella(17,:)=[0;a;0;a];
Punti_24_Cella(14,:)=[0;0;a;a];
Punti_24_Cella(1,:)=[-a;-a;0;0];
Punti_24_Cella(2,:)=[-a;0;-a;0];
Punti_24_Cella(3,:)=[-a;0;0;-a];
Punti_24_Cella(7,:)=[0;-a;-a;0];
Punti_24_Cella(8,:)=[0;-a;0;-a];
Punti_24_Cella(11,:)=[0;0;-a;-a];
Punti_24_Cella(6,:)=[-a;a;0;0];
Punti_24_Cella(5,:)=[-a;0;a;0];
Punti_24_Cella(4,:)=[-a;0;0;a];
Punti_24_Cella(10,:)=[0;-a;a;0];
Punti_24_Cella(9,:)=[0;-a;0;a];
Punti_24_Cella(12,:)=[0;0;-a;a];
Punti_24_Cella(19,:)=[a;-a;0;0];
Punti_24_Cella(20,:)=[a;0;-a;0];
Punti_24_Cella(21,:)=[a;0;0;-a];
Punti_24_Cella(15,:)=[0;a;-a;0];
Punti_24_Cella(16,:)=[0;a;0;-a];
Punti_24_Cella(13,:)=[0;0;a;-a];

% Lati_24_Cella=[1, 2; 2, 3; 3, 4; 4, 1; 5, 6; 6, 7; 7, 8; 8, 5; 9, 10; 10, 11; 11, 12; 12, 9; 13, 14; 14, 15; 15, 16; 16, 13; 1, 5; 2, 6; 3, 7; 4, 8; 1, 13; 2, 14; 3, 15; 4, 16; 5, 9; 6, 10; 7, 11; 8, 12; 9, 13; 10, 14; 11, 15; 12, 16; 17, 1; 17, 2; 17, 3; 17, 4; 17, 5; 17, 6; 17, 7; 17, 8; 18, 5; 18, 6; 18, 7; 18, 8; 18, 9; 18, 10; 18, 11; 18, 12; 19, 9; 19, 10; 19, 11; 19, 12; 19, 13; 19, 14; 19, 15; 19, 16; 20, 1; 20, 2; 20, 14; 20, 13; 20, 5; 20, 6; 20, 9; 20, 10; 21, 3; 21, 4; 21, 7; 21, 8; 21, 11; 21, 12; 21, 15; 21, 16; 22, 5; 22, 8; 22, 9; 22, 12; 22, 1; 22, 4; 22, 13; 22, 16; 23, 15; 23, 2; 23, 3; 23, 6; 23, 7; 23, 10; 23, 11; 23, 14; 24, 1; 24, 2; 24, 3; 24, 4; 24, 13; 24, 14; 24, 15; 24, 16];


% Ciò che segue in commento è servito per trovare la corrispondenza tra i
% vertici nella forma data e quelli classici nel nostro disegno del
% 24-cella, cosa necessaria per avere i lati e tutta la combinatoria del
% politopo
% 
% figure
% hold on
% for k=1:24
%     A=proj_ste_4(Punti_24_Cella(k,:)/sqrt(2));
%     plot3(A(1),A(2),A(3),'o')
% end
% 
% Matrice_Cambio_Base=[1/2,-1/2,1/sqrt(2),0; 1/2,-1/2,-1/sqrt(2),0;  1/2,1/2,0,1/sqrt(2); 1/2,1/2, 0,-1/sqrt(2)];
% M=Matrice_Cambio_Base^(-1);
% 
% figure
% hold on
% for k=1:24
%     if k~=24
%         A=proj_ste_4((M*Punti_24_Cella(k,:)'/sqrt(2))');
%         plot3(A(1),A(2),A(3),'o')
%     end
% end
% Questo crea una matrice di corrispondenza
% t=zeros(24,7);
% for k=1:24
%         t(k,1:4)=Punti_24_Cella(k,:);
%         t(k,5:7)=proj_ste_4((M*Punti_24_Cella(k,:)'/sqrt(2))');
% end
% Questa è la riflessione ortogonale per i vettori su R4, che non ha senso.
% r=zeros(1,5);
% r(1:4)=Punti_24_Cella(1,:)
% T=Riflessione_ortogonale_Associata(r)
% T*[0;0;0;0;1]


% Questo serve per trovare le riflessioni che generano il gruppo di Coxeter
% della 24-cella

Vertici_in_H4=zeros(24,5);
Riflessioni_associate=zeros(5,5,24);
for k=1:24
    r=zeros(5,1);
    r(1:4)=Punti_24_Cella(k,:);
    w=Manda_in_H4(Punti_24_Cella(k,:))';
    e=r+2*w ;
    Riflessioni_associate(:,:,k)=Riflessione_ortogonale_Associata_vettore_positivo(e);
end
h=norm(Riflessioni_associate(:,:,1)* Riflessioni_associate(:,:,2)-Riflessioni_associate(:,:,2)* Riflessioni_associate(:,:,1));
y=[h,a];


Reflections_associated=Riflessioni_associate;
% Questo serviva per vedere quali sono i piani lasciati fissi. Passano per i pun
% ti con a=radical2mezzi (poi mandati in H4).
% for b=0.01:0.01:2
%     Riflessioni_associate(:,:,1)*Manda_in_H4([b;b;0;0])';
% end

% Questo serve per controllare che le riflessioni commutino quando devono
% commutare (ossia che i lati siano davvero i lati giusti)
% g=size(Lati_24_Cella);
% for k=1:g(1)
%     h=norm(Riflessioni_associate(:,:,Lati_24_Cella(k,1))* Riflessioni_associate(:,:,Lati_24_Cella(k,2))-Riflessioni_associate(:,:,Lati_24_Cella(k,2))* Riflessioni_associate(:,:,Lati_24_Cella(k,1)));
%     if h<0.0001
%         y=1
%     end
% end




