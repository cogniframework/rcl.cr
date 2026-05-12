require "./version"
require "./token"
require "./ast"
require "./lexer"
require "./parser"
require "./document"

module RCL
  module Core
    alias ASTNode = RCL::ASTNode
    alias BlockNode = RCL::BlockNode
    alias Document = RCL::Document
    alias Value = RCL::Value

    def self.parse(content : String) : Document
      RCL::Parser.parse(content)
    end

    def self.to_object(document : Document) : Hash(String, RCL::Value)
      document.to_h
    end

    def self.to_object(content : String) : Hash(String, RCL::Value)
      parse(content).to_h
    end
  end
end
