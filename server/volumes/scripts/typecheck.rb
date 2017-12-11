require 'pathname'


module TypeChecking
  class TypeError < StandardError; end

  class Type
    def ===(value)
      abort 'Not implemented'
    end

    def name
      abort 'Not implemented'
    end

    def feedback(x)
      abort 'Not implemented'
    end
    
    def to_s
      name
    end

    def |(other)
      DisjunctionType.new(self, other)
    end

    def &(other)
      ConjunctionType.new(self, other)
    end

    def !
      NegationType.new(self)
    end
  end

  class NameDecorator < Type
    def initialize(name, type)
      abort 'Invalid name' unless String === name
      abort 'Invalid type' unless Type === type

      @name = name
      @type = type
    end

    def ===(value)
      @type === value
    end

    def name
      @name
    end
  end

  class DisjunctionType < Type
    def initialize(*choices)
      @choices = choices
    end

    def ===(value)
      @choices.any? do |choice|
        choice === value
      end
    end

    def name
      @choices.map do |choice|
        choice.name
      end.join("|")
    end

    def feedback(x)
      choices_feedback = @choices.map do |choice|
        choice.feedback x
      end.join(" and ")
    end
  end
  
  class ConjunctionType < Type
    def initialize(*choices)
      @choices = choices
    end

    def ===(value)
      @choices.all? do |choice|
        choice === value
      end
    end

    def name
      @choices.map do |choice|
        choice.name
      end.join("&")
    end

    def feedback(x)
      @choices.select do |choice|
        not (choice === x)
      end.map do |choice|
        choice.feedback x
      end.join(" or ")
    end
  end

  class NegationType < Type
    def initialize(type)
      @type = type
    end

    def ===(value)
      not (@type === value)
    end

    def name
      "not #{@type.name}"
    end
  end

  class PredicateTypeBuilder
    def check(&block)
      @check_proc = block
    end

    def feedback(&block)
      @feedback_proc = block
    end

    attr_reader :check_proc, :feedback_proc
  end

  class PredicateType < Type
    def initialize(&block)
      builder = PredicateTypeBuilder.new
      builder.instance_eval(&block)

      unless builder.check_proc and builder.feedback_proc
        raise "Incomplete type definition"
      end
      
      define_singleton_method(:===, &builder.check_proc)
      define_singleton_method(:feedback, &builder.feedback_proc)
    end
  end

  # Serves as context for TypeChecking.typecheck
  class TypeCheckerContext
    def initialize(environment)
      @environment = environment
    end

    # Looks up value bound to id in environment
    def value_of(id)
      eval(id.to_s, @environment)
    end

    def predicate(&block)
      TypeChecking::PredicateType.new(&block)
    end

    def of_class(class_object)
      abort "Expected class object, got #{class_object.class} instead" unless Class === class_object

      predicate do
        check do |x|
          class_object === x
        end

        feedback do |x|
          "is not of class #{class_object.name}"
        end
      end
    end

    def satisfies_regex(regex)
      abort "Expected regex" unless Regexp === regex

      predicate do
        check do |x|
          String === x and regex =~ x
        end

        feedback do |x|
          "does not satisfy regex #{regex.to_s}"
        end
      end
    end

    def any
      predicate do
        check do |x|
          true
        end

        feedback do |x|
          abort 'BUG'
        end
      end
    end

    def null
      predicate do
        check do |x|
          x == nil
        end

        feedback do |x|
          abort 'is not nil'
        end
      end
    end

    def not_nil
      predicate do
        check do |x|
          x != nil
        end

        feedback do |x|
          abort 'is nil'
        end
      end
    end

    def value(*vals)
      predicate do
        check do |x|
          vals.any? { |val| x == val }
        end

        feedback do |x|
          "is not equal to any of #{vals.map { |val| val.inspect }.join(',')}"
        end
      end
    end

    def string(regex: nil)
      if regex then
        of_class(String) & satisfies_regex(regex)
      else
        of_class(String)
      end
    end

    def regular_expression
      of_class(Regexp)
    end

    def integer
      of_class(Integer)
    end

    def positive(zero: true)
      predicate do
        check do |x|
          if zero
            x >= 0
          else
            x > 0
          end
        end

        feedback do |x|
          "is not positive"
        end
      end
    end

    def positive_integer(zero: true)
      integer & positive(zero: zero)
    end

    def in_range(x, y)
      predicate do
        check do |value|
          x <= value && value <= y
        end

        feedback do |value|
          "is not in range [#{x}, #{y}]"
        end
      end
    end

    def numeric
      of_class(Numeric)
    end

    def matrix(size: nil)
      array(array(numeric, size: nil), size: nil)
    end

    def array(type, size: nil)
      predicate do
        check do |value|
          Array === value and value.all? { |x| type === x } and (if size then value.size == size else true end)
        end

        feedback do |vs|
          if not Array === vs
          then "is not an array"
          else
            vs.select do |v|
              not (type === v)
            end.map do |v|
              type.feedback v
            end.join("\n")
          end
        end
      end
    end

    def symbol
      of_class Symbol
    end

    def bool
      value(true) | value(false)
    end

    def hash
      of_class Hash
    end
      
    def pathname
      of_class Pathname
    end

    def is(symbol)
      predicate do
        check do |x|
          x.send symbol
        end

        feedback do |x|
          "is not #{symbol}"
        end
      end
    end

    def has_extension(extension)
      predicate do
        check do |x|
          Pathname === x && x.extname == extension
        end

        feedback do |x|
          "does not have extension #{extension}"
        end
      end
    end

    def is_existing_file
      predicate do
        check do |x|
          Pathname === x && x.file?
        end

        feedback do |x|
          "is not an existing file in #{Dir.pwd}"
        end
      end
    end

    def is_existing_directory
      predicate do
        check do |x|
          Pathname === x && x.directory?
        end

        feedback do |x|
          "is not an existing directory"
        end
      end          
    end

    def name_of_existing_file
      string & predicate do
        check do |x|
          File.file? x
        end

        feedback do |x|
          "is not the name of an existing file"
        end
      end
    end
    
    def file(extension: nil)
      if extension
        pathname & is_existing_file & has_extension(extension)
      else
        pathname & is_existing_file
      end
    end

    def directory
      pathname & is_existing_directory
    end

    def responds_to(symbol)
      predicate do
        check do |x|
          x.respond_to? symbol
        end

        feedback do |x|
          "does not respond to #{symbol}"
        end
      end
    end

    def assert(**pairs)
      pairs.each do |id, type|
        value = value_of id
      
        unless type === value
          STDERR.puts <<END
--- TYPE ERROR ---
Variable #{id} #{type.feedback(value)}

   to_s: #{value.to_s}
inspect: #{value.inspect}

#{caller_locations.join("\n")}
END
          raise TypeError
        end
      end
    end
  end
end

def typecheck(&block)
  context = block.binding
  TypeChecking::TypeCheckerContext.new(context).instance_eval(&block)
end
