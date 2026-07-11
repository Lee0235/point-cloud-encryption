clear
TR = pcread('ajaccio_2.ply');
P = TR.Location;
[m, n] = size(P);

i = 1;
while i<10
    Ptmp = P(1:5000*i,:);
    PP = pointCloud(Ptmp);
    filename = sprintf('P%d.ply', i);   % 变量名
    pcwrite(PP, filename);      % 写入文件
end
