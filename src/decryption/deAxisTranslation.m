function out = deAxisTranslation(inp, x_min, y_min, z_min)

% 校正回原位置
% tmp = dec2bin(tag)-'0';
% if tmp(3)==1        %第一列，x坐标的校正
%     out(:,1)=inp(:,1)+x_min-1;
% end
% if tmp(2)==1
%     out(:,2)=inp(:,2)+y_min-1;
% end
% if tmp(1)==1
%     out(:,3)=inp(:,3)+z_min-1;
% end

out(:,1)=inp(:,1)+x_min-1;
out(:,2)=inp(:,2)+y_min-1;
out(:,3)=inp(:,3)+z_min-1;
end