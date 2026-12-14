--!strict
-- Build marker used by the VS-00 dry run. Changing MARKER and seeing the new value printed in a
-- Studio playtest proves that a repository change reached Studio through Rojo.
local BuildInfo = {}

BuildInfo.MARKER = "dry-run-v1"

return BuildInfo
