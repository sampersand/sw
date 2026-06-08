# frozen_string_literal: true

SW_VERSION = '0.3.0'

# Have a global variable that's just the filename, not its path. (This is useful in error messages,
# usages, and in `ps` outputs as it's much smaller)
$program_name ||= File.basename(Process.argv0)

def abort!(message=$!)
  abort("#$program_name: #{message}")
end

def warn!(message, **kw)
  warn("#$program_name: #{message}", **kw)
end

def x!(cmd)
  puts "running: #{cmd}" if $VERBOSE
  result = Kernel.`(cmd) #`

  if $?.success?
    result
  else
    raise RuntimeError, "Command failed with exit 1: #{cmd}", caller(1)
  end
end
