source "http://rubygems.org"

LOCAL_GEM_PATH = Bundler.settings['local.gem_path'] || '..'
LOCAL_GEMS = Bundler.settings['local.gems']&.split(/[,;]|\s+/) || []

def local_gem(gem_name, version = nil, transitive: true, **options)
  if LOCAL_GEMS.include?(gem_name) && File.exist?("#{LOCAL_GEM_PATH}/#{gem_name}/#{gem_name}.gemspec")
    options[:path] = "#{LOCAL_GEM_PATH}/#{gem_name}"
    # gemspec requires ffi/libfuse/gem_helper, load it from the local gem rather than activating an installed one
    $LOAD_PATH.unshift(File.expand_path("#{options[:path]}/lib", __dir__))
    warn "local gem #{LOCAL_GEM_PATH}/#{gem_name} - #{options}"
  end
  gem gem_name, version, **options if options[:path] || !transitive
end


local_gem 'ffi-libfuse'
local_gem 'rfuse'

gemspec
