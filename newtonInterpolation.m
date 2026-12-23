function result = newtonInterpolation(xa,ya,x);

d = dividedDifference(xa,ya);
result = NewtonForm(xa,d,x);
end
