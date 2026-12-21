function out = finishlead(a,b,window)
%FINISHLEAD Exact comparison of independent discrete completion times.
%   OUT = FINISHLEAD(A,B) accepts nonnegative probability masses or counts.
%   A(k+1) and B(k+1) represent completion after k turns or time units.
%   OUT.margin is B minus A. Positive values mean A finishes first.
%   OUT.mass gives probability for each margin. OUT.aFirst, .bFirst and
%   .tie are mutually exclusive. OUT.meanLead is the expected margin.
%
%   OUT = FINISHLEAD(A,B,W) also reports OUT.within for |margin| <= W
%   and OUT.aAhead and OUT.bAhead for leads strictly greater than W.
%
%   Example:
%     r = finishlead([0 3 1],[0 1 1],1);
%     disp([r.aFirst r.tie r.bFirst]) % 0.375 0.500 0.125
%
%   This is a finite-support model. Do not silently drop censored outcomes.
%   See also CONV, CUMSUM.
if nargin < 3
    window = 0;
end
if ~isnumeric(window) || ~isscalar(window) || ~isreal(window) || ...
        ~isfinite(window) || window < 0 || window ~= floor(window)
    error('finishlead:Window','Window must be a nonnegative integer.');
end
window = double(window);
a = normalizeWeights(a);
b = normalizeWeights(b);
m = (1-numel(a)):(numel(b)-1);
p = conv(fliplr(a),b);
p = p ./ sum(p);
out.margin = m;
out.mass = p;
out.cdf = cumsum(p);
out.aFirst = sum(p(m>0));
out.bFirst = sum(p(m<0));
out.tie = p(m==0);
out.within = sum(p(abs(m)<=window));
out.aAhead = sum(p(m>window));
out.bAhead = sum(p(m< -window));
out.meanLead = sum(m.*p);
end

function p = normalizeWeights(v)
if ~isnumeric(v) || ~isreal(v) || ~isvector(v) || isempty(v) || ...
        any(~isfinite(v(:))) || any(v(:)<0) || ~any(v(:)>0)
    error('finishlead:Weights','Expected a nonnegative finite vector with positive mass.');
end
p = full(double(v(:).'));
p = p ./ max(p);
p = p ./ sum(p);
end
