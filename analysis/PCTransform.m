function ptCloudOut = PCTransform(PtCloud, Xtrans,Ytrans, Ztrans, theta)
% 点云平移旋转函数
% PtCloud, Xtrans,Ytrans, Ztrans, theta 分别为待平移的点云，xyz轴要平移的量，以及旋转角度
% 指定旋转角度theta
% https://blog.csdn.net/weixin_46098577/article/details/119347016?spm=1001.2014.3001.5506
% 以度（°）为单位指定旋转角度，并创建3×3旋转矩阵

rot1 = [ cosd(theta) sind(theta) 0; ...
       -sind(theta) cosd(theta) 0; ...
       0 0 1];                              % 指定旋转量
    
trans = [Xtrans Ytrans Ztrans];             % 分别指定x | y | z 平移量

tform = rigid3d(rot1,trans);                % 根据旋转矩阵和平移向量创建刚性变换rigid3d对象

ptCloudOut = pctransform(PtCloud,tform);    % 点云平移旋转
end
