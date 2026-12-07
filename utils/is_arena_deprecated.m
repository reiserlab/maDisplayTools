function tf = is_arena_deprecated(filepath)
% IS_ARENA_DEPRECATED True if an arena YAML has a top-level "deprecated: true"
%
%   tf = is_arena_deprecated(filepath)
%
%   For arena pickers that filter a folder of configs. Reads the flag with the
%   same YAML parser and the same rule as load_arena_config (the parsed value
%   must be boolean true), but skips the geometry work. A deprecated arena is
%   one that will not be built again: its file still loads and its arena ID
%   stays reserved, so existing patterns keep working, but it is not offered
%   for new work.
%
%   Returns false if the file cannot be read or parsed, so a broken file stays
%   visible and fails with a real error when it is selected.

tf = false;
try
    raw = yamlread(filepath);
catch
    return;
end
tf = isstruct(raw) && isfield(raw, 'deprecated') && isequal(raw.deprecated, true);
end
