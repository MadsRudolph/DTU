function fig = ak_fig(w, h)
% New light-theme figure of w x h pixels (shows inline in a live script).
fig = figure('Color', 'w', 'Position', [0 0 w h]);
try, theme(fig, 'light'); catch, end
end
