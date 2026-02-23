class Bungler
  attr_reader :scripts
  def load_scripts
    @scripts =  Dir.entries Bungler.scripts.first
  end
end

class Bungler

  def self.scripts
    [ '/home/wi/junktco/src/junktion/scripts/*.js' ]
  end
end

bung = Bungler.new

binding.irb
