module Challenges
    module Templates
        def self.regex(positive_matches:, negative_matches:)
            m = Module.new

            source = <<-END
                include Challenges::Judging::BoolJudgment

                def inputs
                    unless @inputs
                        context = InputsContext.new

                        context.instance_eval do
                            regex :regex
                        end

                        @inputs = context.build
                    end

                    @inputs
                end

                def judge(regex:)
                    Challenges::Judging.regex(
                        regex: regex,
                        positive_matches: #{positive_matches},
                        negative_matches: #{negative_matches},
                        success: true,
                        failure: false
                    )
                end
            END

            m.module_eval source

            m
        end

        def self.integer(expected:)
            m = Module.new

            source = <<-END
                include Challenges::Judging::BoolJudgment

                def inputs
                    unless @inputs
                        context = InputsContext.new

                        context.instance_eval do
                            integer :number
                        end

                        @inputs = context.build
                    end

                    @inputs
                end

                def judge(number:)
                    number == #{expected}
                end
            END

            m.module_eval source

            m
        end

        def self.numerical(expected:, variable: :number, epsilon: 0.01)
            m = Module.new

            source = <<-END
                include Challenges::Judging::BoolJudgment

                def inputs
                    unless @inputs
                        context = InputsContext.new

                        context.instance_eval do
                            numerical :#{variable}
                        end

                        @inputs = context.build
                    end

                    @inputs
                end

                def judge(#{variable}:)
                    (#{variable} - #{expected}).abs <= #{epsilon}
                end
            END

            m.module_eval source

            m
        end

        def self.text(expected:, variable: 'text', case_sensitive: true)
            m = Module.new

            if String === expected
                source = <<-END
                    include Challenges::Judging::BoolJudgment

                    def inputs
                        unless @inputs
                            context = InputsContext.new

                            context.instance_eval do
                                text :#{variable}
                            end

                            @inputs = context.build
                        end

                        @inputs
                    end

                    def judge(#{variable}:)
                        if #{case_sensitive}
                            #{variable} == "#{expected}"
                        else
                            #{variable}.downcase == "#{expected}".downcase
                        end
                    end
                END
            elsif Regexp === expected
                source = <<-END
                    include Challenges::Judging::BoolJudgment
                    
                    def inputs
                        unless @inputs
                            context = InputsContext.new

                            context.instance_eval do
                                text :#{variable}
                            end

                            @inputs = context.build
                        end

                        @inputs
                    end

                    def judge(#{variable}:)
                        if #{expected.inspect} =~ #{variable}
                            true
                        else
                            false
                        end
                    end
                END
            else
                raise "Invalid argument"
            end

            m.module_eval source

            m
        end

        def self.matrix(expected:, variable: 'matrix')
            m = Module.new

            source = <<-END
                include Challenges::Judging::BoolJudgment

                def inputs
                    unless @inputs
                        context = InputsContext.new

                        context.instance_eval do
                            text :#{variable}
                        end

                        @inputs = context.build
                    end

                    @inputs
                end

                def judge(#{variable}:)
                    Challenges::Judging.matrix2d(actual: matrix, expected: #{expected})
                end
            END

            m.module_eval source

            m
        end
    end
end