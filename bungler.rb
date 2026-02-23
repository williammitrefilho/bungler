class Bungler

  def self.js_dir = '/home/mitre/junktco/src/junktion-front'

  def self.css_dir = '/home/mitre/junktco/src/junktion-front'
  
  def self.template_dir = '/home/mitre/junktco/src/junktion-front/templates'

  def self.home_dir = "/home/mitre/junktco/global_stage"
  
  def self.bungle template_name = "index"
    filename = "#{self.template_dir}/#{template_name}.htmlt"
    data = File.read filename
    
    Bungler.inject_scripts_on data
    Bungler.inject_styles_on data
    destination = "#{self.home_dir}/#{template_name}.html"
    File.write destination, data
    data
  end
  def self.inject_scripts_on data
    data.gsub!(/\{scripple\s(.+\.js)\>/) { |match|
      Bungler.load $1
    }
  end
  def self.inject_styles_on data
    data.gsub! "{styledata}", Bungler.make_tag_for("css")
  end
  def self.load filename
    source_path = "#{self.js_dir}/#{filename}"
    File.read source_path
  end
  def self.make_tag_for category
    filenames = Bungler.all_files_of category
    tag_data = filenames.map{ |filename|
      File.read filename
    }.join
  end
  def self.all_files_of category
    search_root = Bungler.send("#{category}_dir")
    return Dir.glob "#{search_root}/**/*.#{category}"
  end
end
