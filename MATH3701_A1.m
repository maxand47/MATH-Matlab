clc
clear all

syms u
syms s

theta = {...
    @(u) cos(u)-1;...
    @(u) cos(u)-u.^2/2-1;...
    @(u) u.*cos(u) - sin(u);...
    @(u) u.^2.*cos(u)-2*u.*sin(u)-2*cos(u)+2};

for n=1:4
    xdash{n} = @(u)sin(theta{n}(u));
    ydash{n} = @(u)cos(theta{n}(u));
end
% alphadash {n}{1}, alphadash {n}{2} = xdash_n, ydash_n

for n=1:4
    x{n} = @(s)integral(@(u)xdash{n}(u),0,s);
    y{n} = @(s)integral(@(u)ydash{n}(u),0,s);
end

s=-10:0.01:10;
xs=zeros(4,length(s));
ys=zeros(4,length(s));

for n=1:4
    xs(n,:) = arrayfun(x{n},s);
    ys(n,:) = arrayfun(y{n},s);
end

for n=1:4
    figure
    plot(xs(n,:),ys(n,:))
    xline(0) 
    yline(0)
    axis equal
    title(['Curve ' num2str(n)])
end
