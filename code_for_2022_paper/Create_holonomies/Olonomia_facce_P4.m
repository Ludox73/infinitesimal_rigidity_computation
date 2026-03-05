
%P24

Reflections_associated=zeros(5,5,10);

Reflections_associated(:,:,1)=[-1, 0, 0, 0, 0; 0, 1, 0, 0, 0; 0, 0, 1, 0, 0; 0, 0, 0, 1, 0; 0, 0, 0, 0, 1; ];
Reflections_associated(:,:,2)=[1, 0, 0, 0, 0; 0, -1, 0, 0, 0; 0, 0, 1, 0, 0; 0, 0, 0, 1, 0; 0, 0, 0, 0, 1; ];
Reflections_associated(:,:,10)=[1, 0, 0, 0, 0; 0, 1, 0, 0, 0; 0, 0, -1, 0, 0; 0, 0, 0, 1, 0; 0, 0, 0, 0, 1; ];
Reflections_associated(:,:,8)=[1, 0, 0, 0, 0; 0, 1, 0, 0, 0; 0, 0, 1, 0, 0; 0, 0, 0, -1, 0; 0, 0, 0, 0, 1; ];
Reflections_associated(:,:,9)=[1, 0, 0, 0, 0; 0, 1, 0, 0, 0; 0, 0, -1, -2, 2; 0, 0, -2, -1, 2; 0, 0, -2, -2, 3; ];
Reflections_associated(:,:,7)=[1, 0, 0, 0, 0; 0, -1, 0, -2, 2; 0, 0, 1, 0, 0; 0, -2, 0, -1, 2; 0, -2, 0, -2, 3; ];
Reflections_associated(:,:,5)=[1, 0, 0, 0, 0; 0, -1, -2, 0, 2; 0, -2, -1, 0, 2; 0, 0, 0, 1, 0; 0, -2, -2, 0, 3; ];
Reflections_associated(:,:,3)=[-1, 0, 0, -2, 2; 0, 1, 0, 0, 0; 0, 0, 1, 0, 0; -2, 0, 0, -1, 2; -2, 0, 0, -2, 3; ];
Reflections_associated(:,:,6)=[-1, 0, -2, 0, 2; 0, 1, 0, 0, 0; -2, 0, -1, 0, 2; 0, 0, 0, 1, 0; -2, 0, -2, 0, 3; ];
Reflections_associated(:,:,4)=[-1, -2, 0, 0, 2; -2, -1, 0, 0, 2; 0, 0, 1, 0, 0; 0, 0, 0, 1, 0; -2, -2, 0, 0, 3; ];

M=zeros (10,10);
for k = 1:10
for h=1:10
if norm(Reflections_associated(:,:,h)* Reflections_associated(:,:,k)-Reflections_associated(:,:,k)* Reflections_associated(:,:,h))<10^-5
M(h,k)=1;
end
end
end
s=size(M);
M=M-diag(ones(1,s(1)));
M