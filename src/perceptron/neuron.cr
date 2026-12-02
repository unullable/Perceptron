# require "csv"
require "random"

class Perceptron::Neuron
  # neuron bias
  property bias : Float64

  # number of inputs
  property no   : Int32

  # neuron input weights
  getter   weights : Array(Float64)

  def initialize(@bias = 0.0, @no = 2)
    @weights = [] of Float64
    @no.times { |_| @weights << 0.0 }
  end

  # def initialize(filename : String, @bias = -1.0, @no = 2)
  #   # todo: load a saved model from a file. (open-weight model)
  # end

  # :nodoc
  private def sigma(x : Array(Float64)) : Float64
    raise Exception.new("W and X must be of same size") if weights.size != x.size
    sum = 0_f64
    x.each_with_index { |_, i| sum += weights[i] * x[i] }
    sum
  end

  # Heaviside step function
  # H(x) = { 1, ∀x∊[0, ∞) | 0, ∀x∊(-∞, 0) }
  def step(x : Array(Float64)) : Float64
    z = sigma(x) + bias
    return 1.0 if z >= 0.0
    0.0
  end

  # error calculation
  def error(y : Float64, y_hat : Float64) : Float64
    y - y_hat
  end
end
