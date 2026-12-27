require 'benchmark_driver/bulk_output'
require 'benchmark_driver/config'
require 'benchmark_driver/job_parser'
require 'benchmark_driver/output'
require 'benchmark_driver/rbenv'
require 'benchmark_driver/chruby'
require 'benchmark_driver/rvm'
require 'benchmark_driver/repeater'
require 'benchmark_driver/ridkuse'
require 'benchmark_driver/ruby_interface'
require 'benchmark_driver/runner'
require 'benchmark_driver/version'

# Opens the standard library's Benchmark module without loading the library,
# which benchmark_driver doesn't use.
module Benchmark
  # Runs the benchmarks defined in the block and reports the results through
  # the selected output. Takes the same options as
  # BenchmarkDriver::RubyInterface.run.
  def self.driver(**args, &block)
    BenchmarkDriver::RubyInterface.run(**args, &block)
  end
end
