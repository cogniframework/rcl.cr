require "../spec_helper"
require "../../src/rcl/core"

describe "RCL core/extended split" do
  it "exposes parse and to_object via core entrypoint" do
    source = <<-RCL
    config do
      port = 8080
    end
    RCL

    doc = RCL::Core.parse(source)
    obj = RCL::Core.to_object(doc)
    obj["config"].as(Hash(String, RCL::Value))["port"].should eq(8080)
  end

  it "keeps extended entrypoint formatter and converters" do
    source = <<-RCL
    config do
      region "us" do
        name = "My Name"
      end
    end
    RCL

    doc = RCL.parse_string(source)
    RCL.format(doc).should contain("region \"us\" do")
    RCL.to_toml(doc).should contain("[config.regions.us]")
  end
end
