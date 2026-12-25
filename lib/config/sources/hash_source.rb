module Config
  module Sources
    class HashSource
      attr_accessor :hash

      def initialize(hash)
        @hash = hash
      end

      # returns a copy of the hash that was passed in to initialize,
      # because the other sources are merged into it
      def load
        hash.is_a?(Hash) ? deep_dup(hash) : {}
      end

      private

      def deep_dup(value)
        case value
        when Hash
          value.dup.tap { |copy| copy.each { |key, element| copy[key] = deep_dup(element) } }
        when Array
          value.map { |element| deep_dup(element) }
        else
          value
        end
      end
    end
  end
end
