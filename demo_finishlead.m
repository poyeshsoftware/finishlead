% Discrete completion times in one-minute bins.
r = finishlead([0 3 8 6 1],[0 1 3 5 7 2],1);
disp([r.aAhead r.within r.bAhead]);
bar(r.margin,r.mass);
xlabel('Minutes saved by A');
ylabel('Probability');
title('Distribution of the finishing margin');
