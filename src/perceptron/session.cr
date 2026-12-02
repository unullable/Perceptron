require "./neuron"

class Perceptron::Session
  # :nodoc
  # property  epochs          : Int32

  # :nodoc
  property  lrate           : Float64

  # :nodoc
  getter    neuron          : Perceptron::Neuron

  def initialize(@neuron : Perceptron::Neuron, @lrate = 0.001)
  end

  # :nodoc
  private def update_weights(error : Float64, x : Array(Float64))
    @neuron.weights.each_with_index do |_, i|
      @neuron.weights[i] += lrate * error * x[i]
    end
  end

  # :nodoc
  private def update_bias(error : Float64)
    @neuron.bias += error * lrate
  end

  # train the model given the feature vector *v_inputs*
  # return `true` when the model predicted correct, else return `false`
  def fit(v_inputs : Array(Float64), target : Int32) : Bool
    # make prediction
    y = @neuron.step(v_inputs)

    # calculate error
    err = @neuron.error(target.to_f64, y)

    return true if err == 0.0

    # wrong prediction, update weight and bias
    update_weights  err, v_inputs
    update_bias     err

    false
  end
end
