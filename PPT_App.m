classdef PPT_App < matlab.apps.AppBase
methods
function app = PPT_App
fig = uifigure('Name','Phuong phap tinh','Position',[100 100 950 520]);
tg = uitabgroup(fig,'Position',[1 1 950 520]);

% ----- Nghiem -----
[g,ax1] = tab(tg,'Nghiệm');
f1 = inp(g,1,'f(x) =','x^3-2*x^2-4*x+7'); kh = inp(g,2,'Khoảng [a b]','1 1.8');
ss = inp(g,3,'Sai số','1e-4'); m1 = drop(g,4,'Phương pháp',{'Chia đôi','Lặp đơn','Newton'});
r1 = out(g,6,'Nghiệm'); n1 = out(g,7,'Số lần lặp'); btn(g,5,@nghiem);

% ----- Noi suy -----
[g,ax2] = tab(tg,'Nội suy');
x2 = inp(g,1,'x','0 1 2 4'); y2 = inp(g,2,'y','1 3 2 5');
m2 = drop(g,3,'Phương pháp',{'Newton','Lagrange'}); v2 = inp(g,4,'Giá trị cần nội suy','3');
p2 = out(g,6,'Đa thức'); r2 = out(g,7,'Kết quả'); btn(g,5,@noisuy);

% ----- Hoi quy -----
[g,ax3] = tab(tg,'Hồi quy');
x3 = inp(g,1,'x','1 2 3 4 5'); y3 = inp(g,2,'y','2.7 7.4 20 55 148');
m3 = drop(g,3,'Mô hình',{'Tuyến tính','Hàm mũ a*b^x','Mũ e a*e^(bx)','Logarit'});
v3 = inp(g,4,'Giá trị dự đoán','6');
p3 = out(g,6,'Phương trình'); r3 = out(g,7,'Dự đoán'); btn(g,5,@hoiquy);

% ----- Dao ham -----
g = tab(tg,'Đạo hàm');
src4 = drop(g,1,'Nguồn',{'Hàm số','Dữ liệu x, y'});
f4 = inp(g,2,'f(x) =','exp(x)'); h4 = inp(g,3,'Bước h (hàm số)','0.01');
x4 = inp(g,4,'x','0 0.5 1 1.5 2'); y4 = inp(g,5,'y','0 0.25 1 2.25 4');
m4 = drop(g,6,'Phương pháp',{'Tiến','Lùi','Trung tâm'});
o4 = drop(g,7,'Sai số (trung tâm: O(h^2))',{'O(h)','O(h^2)'});
v4 = inp(g,8,'Tính tại x0','1'); r4 = out(g,10,'Kết quả'); btn(g,9,@daoham);

% ----- Tich phan -----
g = tab(tg,'Tích phân');
src5 = drop(g,1,'Nguồn',{'Hàm số','Dữ liệu x, y'});
f5 = inp(g,2,'f(x) =','x^2'); c5 = inp(g,3,'Cận [a b]','0 3'); N5 = inp(g,4,'N','6');
x5 = inp(g,5,'x (cách đều)','0 1 2 3'); y5 = inp(g,6,'y','0 1 4 9');
m5 = drop(g,7,'Phương pháp',{'Hình thang','Simpson 1/3','Simpson 3/8'});
r5 = out(g,9,'Kết quả'); btn(g,8,@tichphan);

% ----- Gioi thieu -----
t = uitab(tg,'Title','Giới thiệu nhóm');
uilabel(t,'Text','Đề tài: Phương pháp tính trên MATLAB','Position',[30 440 600 30],'FontSize',18);
tv = {1,'Trần Duy Thanh','24207040',''
      2,'Nguyễn Trung Hiếu','24207092',''
      3,'Quách Gia Thịnh','24207105',''
      4,'Đào Huy Hoàng','24207093',''};
uitable(t,'Data',tv,'ColumnName',{'STT','Họ tên','MSSV','Nhiệm vụ'},'ColumnEditable',true,'Position',[30 180 880 240]);

    function nghiem(~,~)
        f = ham(f1.Value); k = so(kh.Value); tol = so(ss.Value);
        assert(f(k(1))*f(k(2))<=0,'f(a), f(b) phải trái dấu.');
        fn = {@chia_doi,@lap_don,@newton_pt};
        [x,n] = fn{m1.Value}(f,k(1),k(2),tol);
        r1.Value = sprintf('%.8g',x); n1.Value = sprintf('%d',n);
        t_ = linspace(k(1)-1,k(2)+1,400);
        plot(ax1,t_,f(t_),t_,0*t_,'k:',x,f(x),'ro'); grid(ax1,'on');
    end
    function noisuy(~,~)
        x = so(x2.Value); y = so(y2.Value); v = so(v2.Value);
        assert(numel(x)==numel(y) && numel(unique(x))==numel(x),'x, y cùng số phần tử, x không trùng.');
        fn = {@noisuy_newton,@noisuy_lagrange}; P = fn{m2.Value}(x,y);
        s = sprintf('%+.5g*x^%d ',[P; numel(P)-1:-1:0]);
        p2.Value = s; r2.Value = sprintf('%.8g',polyval(P,v));
        t_ = linspace(min([x v]),max([x v]),400);
        plot(ax2,t_,polyval(P,t_),x,y,'ko',v,polyval(P,v),'r*'); grid(ax2,'on');
    end
    function hoiquy(~,~)
        x = so(x3.Value); y = so(y3.Value); v = so(v3.Value);
        assert(numel(x)==numel(y) && numel(x)>1,'x, y phải cùng số phần tử.');
        k = m3.Value;
        fn = {@hq_tuyentinh,@hq_mu,@hq_mu_e,@hq_log}; [a,b] = fn{k}(x,y);
        md = {@(t) a+b*t, @(t) a*b.^t, @(t) a*exp(b*t), @(t) a+b*log(t)};
        fm = {'y = %.5g + (%.5g)x','y = %.5g * (%.5g)^x','y = %.5g * e^(%.5g x)','y = %.5g + (%.5g)ln(x)'};
        assert(k<4 || v>0,'Logarit cần x > 0.');
        p3.Value = sprintf(fm{k},a,b); r3.Value = sprintf('%.8g',md{k}(v));
        t_ = linspace(min([x v]),max([x v]),400);
        plot(ax3,t_,md{k}(t_),x,y,'ko',v,md{k}(v),'r*'); grid(ax3,'on');
    end
    function daoham(~,~)
        v = so(v4.Value);
        if src4.Value == 1
            f = ham(f4.Value); h = so(h4.Value);
        else
            x = so(x4.Value); y = so(y4.Value); h = x(2)-x(1);
            assert(numel(x)==numel(y) && all(abs(diff(x)-h)<1e-9),'x phải cách đều, cùng cỡ y.');
            f = @(t) tra(x,y,t);
        end
        fn = {@dh_tien,@dh_lui,@dh_trungtam};
        r4.Value = sprintf('%.8g',fn{m4.Value}(f,v,h,o4.Value));
    end
    function tichphan(~,~)
        if src5.Value == 1
            f = ham(f5.Value); c = so(c5.Value); N = so(N5.Value);
            assert(N>=1 && N==round(N),'N phải nguyên dương.');
            h = (c(2)-c(1))/N; y = f(linspace(c(1),c(2),N+1));
        else
            x = so(x5.Value); y = so(y5.Value); h = x(2)-x(1);
            assert(numel(x)==numel(y) && all(abs(diff(x)-h)<1e-9),'x phải cách đều, cùng cỡ y.');
        end
        fn = {@hinh_thang,@simpson13,@simpson38};
        r5.Value = sprintf('%.10g',fn{m5.Value}(y,h));
    end
    function btn(g,row,cb)
        b = uibutton(g,'Text','Tính','ButtonPushedFcn',@run);
        b.Layout.Row = row; b.Layout.Column = 2;
        function run(~,~)
            try, cb(); catch e, uialert(fig,e.message,'Lỗi'); end
        end
    end
end
end
end

function [g,ax] = tab(tg,name)
t = uitab(tg,'Title',name); g = uigridlayout(t,[10 3]);
g.ColumnWidth = {170,260,'1x'}; g.RowHeight = repmat({30},1,10);
if nargout > 1, ax = uiaxes(g); ax.Layout.Row = [1 10]; ax.Layout.Column = 3; end
end
function c = place(c,row,col)
c.Layout.Row = row; c.Layout.Column = col;
end
function e = inp(g,row,txt,val)
place(uilabel(g,'Text',txt),row,1); e = place(uieditfield(g,'Value',val),row,2);
end
function e = out(g,row,txt)
e = inp(g,row,txt,''); e.Editable = 'off';
end
function d = drop(g,row,txt,items)
place(uilabel(g,'Text',txt),row,1); d = place(uidropdown(g,'Items',items,'ItemsData',1:numel(items)),row,2);
end
function f = ham(s)
f0 = str2func(['@(x) ' vectorize(s)]); f = @(x) f0(x) + 0*x;
end
function v = so(s)
v = str2num(s); assert(~isempty(v),'Dữ liệu nhập không hợp lệ.'); v = v(:)';
end
function v = tra(x,y,t)
i = find(abs(x-t)<1e-9,1); assert(~isempty(i),'Không đủ điểm dữ liệu quanh x0.'); v = y(i);
end
