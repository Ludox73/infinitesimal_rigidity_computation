spazi=1000;

X=linspace(0.001,5,spazi);
Y=[];

n=4;

Punti_ngonb=zeros(n,4);

for index1=1:n
Punti_ngonb(index1,:)=[cos(2*pi/n*index1); sin(2*pi/n*index1); 0; 0];
end

for ind = 1:spazi
a=X(ind);


Punti_ngon=a*Punti_ngonb;

Reflections_associated=zeros(5,5,n);
for k=1:n
    r=zeros(5,1);
    r(1:4)=Punti_ngon(k,:);
    w=Manda_in_H4(Punti_ngon(k,:))';
    Reflections_associated(:,:,k)=Rifl_vett_hyp(w);
end
h=norm(Reflections_associated(:,:,1)* Reflections_associated(:,:,2)* (Reflections_associated(:,:,2)* Reflections_associated(:,:,1))^-1 - eye(5));
Y(ind)=h;
end

figure
plot(X,Y.*(Y<100))