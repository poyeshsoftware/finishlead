function check_finishlead
% Compare the convolution with enumeration on unequal supports.
for n=1:12
    for m=1:9
        a = (1:n).^2;
        b = m:-1:1;
        r = finishlead(a',b,2);
        truth = zeros(1,m+n-1);
        for i=1:n
            for j=1:m
                truth(n+j-i) = truth(n+j-i)+a(i)*b(j);
            end
        end
        assert(max(abs(r.mass - truth/sum(truth)))<1e-12);
        assert(abs(r.within+r.aAhead+r.bAhead-1)<1e-12);
        assert(abs(r.meanLead+finishlead(b,a).meanLead)<1e-12);
    end
end
r = finishlead([0 3 1],[0 1 1],1);
assert(isequal([r.aFirst r.tie r.bFirst],[.375 .5 .125]));
r = finishlead([realmax realmax],1);
assert(r.tie==.5);
for bad = {[],[1 NaN],[-1 2],[0 0],1i}
    try
        finishlead(bad{1},1);
        error('accepted bad input');
    catch err
        assert(strcmp(err.identifier,'finishlead:Weights'));
    end
end
disp('108 enumeration comparisons passed')
end
