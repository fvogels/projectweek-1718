require 'contracts'
require 'open3'


module External
    extend Contracts::TypeChecking

    class ExecutionError < StandardError
    end
  
    def self.execute(path)
      typecheck do
        assert(path: string | pathname)
      end
      
      output, status = Open3.capture2e(path.to_s)
  
      if status != 0 then
        raise ExecutionError, "*** ERROR while executing #{path}"
      end
    end
end