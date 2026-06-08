# frozen_string_literal: true

require_relative "sw/version"

# Have a global variable that's just the filename, not its path. (This is useful in error messages,
# usages, and in `ps` outputs as it's much smaller)
$program_name ||= File.basename(Process.argv0)

def abort(message=$!, prefix: true)
  if prefix
    super("#$program_name: #{message}")
  else
    super(message)
  end
end

def warn(message, prefix: true, **kw)
  if prefix
    super("#$program_name: #{message}", **kw)
  else
    super(message.to_s, **kw)
  end
end

