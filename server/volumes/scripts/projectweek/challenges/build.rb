require 'contracts'
require 'fileutils'
require 'pathname'

require 'external'


module Challenges
    module Build
        extend Contracts::TypeChecking

        class BuildError < StandardError; end

        def self.to_pathname(x)
            if Pathname === x
                x
            elsif String === x
                Pathname.new x
            else
                raise BuildError, "Cannot convert #{x.inspect} to pathname"
            end
        end

        def self.tex_to_pdf(tex_path)
            tex_path = to_pathname tex_path

            typecheck do
                assert(tex_path: file(extension: '.tex'))
            end

            pdf_path = tex_path.sub_ext('.pdf')
        
            External.execute("pdflatex -interaction=nonstopmode #{tex_path.to_s}")

            pdf_path
        end

        def self.pdf_to_png(pdf_path)
            pdf_path = to_pathname pdf_path

            typecheck do
                assert(pdf_path: file(extension: '.pdf'))
            end

            pdf_path = Pathname.new pdf_pathstring
            png_path = tex_path.sub_ext('.png')
        
            External.execute("convert --density 300 #{pdf_path.to_s} #{png_path.to_s}")

            png_path
        end
        
        def self.export(path)
            path = to_pathname path

            typecheck do
                assert(path: file)
            end

            resource_directory = Pathname.pwd + 'resources'
            resource_directory.mkpath

            FileUtils.cp(path.to_s, resource_directory.to_s)
        end

        def self.export_tex_to_png(tex_path)
            pdf_path = tex_to_pdf tex_path
            png_path = pdf_to_png pdf_path
            export png_path
        end
    end
end