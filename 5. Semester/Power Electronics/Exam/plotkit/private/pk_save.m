function pk_save(fig, name)
% Save the figure as plots/<name>.png next to the current folder, if a name was given.
if strlength(name) == 0, return; end
d = fullfile(pwd, 'plots'); if ~exist(d, 'dir'), mkdir(d); end
f = fullfile(d, name + ".png");
exportgraphics(fig, f, 'Resolution', 130);
fprintf('saved %s\n', f);
end
