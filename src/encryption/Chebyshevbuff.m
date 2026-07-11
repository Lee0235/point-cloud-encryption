%%
k=linspace(0,100,300);
x = zeros(1,100);
x(1)=0.2;

t=zeros(1,300);
tic
for m=1:300
    tic
    for i=1:100
        x(i+1)=cos(k(m)*cos(x(i))^-1);
    end
    t(m)=toc;
    hold on
    axis([0,100,0,1])
    plot(k(m),x,'b.', 'Markersize',2)
    xlabel('k')
    ylabel('x')
end
timetoutle=toc