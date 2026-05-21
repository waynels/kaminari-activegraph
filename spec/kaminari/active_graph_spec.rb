require 'spec_helper'

RSpec.describe Kaminari::ActiveGraph do
  it 'has a version number' do
    expect(Kaminari::ActiveGraph::VERSION).not_to be_nil
  end

  it 'defines the Paginated class' do
    expect(defined?(Kaminari::ActiveGraph::Paginated)).to eq('constant')
  end

  it 'defines the Extension module' do
    expect(defined?(Kaminari::ActiveGraph::Extension)).to eq('constant')
  end
end
