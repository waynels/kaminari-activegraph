require 'spec_helper'

RSpec.describe Kaminari::ActiveGraph::Paginated do
  # A minimal stand-in for an ActiveGraph QueryProxy / model. It implements the
  # subset of the ActiveGraph query API that Paginated relies on, so the gem
  # can be exercised without spinning up a real Neo4j connection.
  class FakeSource
    attr_reader :records, :skip_value, :limit_value

    def initialize(records)
      @records = records
      @skip_value = 0
      @limit_value = records.size
    end

    def model
      FakeModel
    end

    def count
      @records.size
    end

    def skip(n)
      dup_with(skip_value: n, limit_value: @limit_value)
    end

    def limit(n)
      dup_with(skip_value: @skip_value, limit_value: n)
    end

    def to_a
      @records.drop(@skip_value).take(@limit_value)
    end

    def each(&block)
      to_a.each(&block)
    end

    private

    def dup_with(skip_value:, limit_value:)
      copy = self.class.new(@records)
      copy.instance_variable_set(:@skip_value, skip_value)
      copy.instance_variable_set(:@limit_value, limit_value)
      copy
    end
  end

  class FakeModel
    def self.default_per_page; 25; end
    def self.max_per_page;     nil; end
    def self.max_pages;        nil; end
    def self.name;             'FakeModel'; end

    def self.model_name
      Struct.new(:human).new('fake model')
    end
  end

  let(:source) { FakeSource.new((1..100).to_a) }

  it 'defaults current_page to 1 when nil/0/negative is given' do
    expect(described_class.new(source, nil).current_page).to eq(1)
    expect(described_class.new(source, 0).current_page).to eq(1)
    expect(described_class.new(source, -3).current_page).to eq(1)
  end

  it 'uses the model default_per_page when per_page is omitted' do
    paginated = described_class.new(source, 1)
    expect(paginated.per_page).to eq(25)
    expect(paginated.limit_value).to eq(25)
  end

  it 'computes offset based on current_page and per_page' do
    paginated = described_class.new(source, 3, 10)
    expect(paginated.offset_value).to eq(20)
  end

  it 'returns the correct slice of records via items' do
    paginated = described_class.new(source, 2, 10)
    expect(paginated.to_a).to eq((11..20).to_a)
  end

  it 'exposes total_count from the source' do
    paginated = described_class.new(source, 1, 10)
    expect(paginated.total_count).to eq(100)
  end

  it 'supports the kaminari #per chaining method' do
    paginated = described_class.new(source, 2, 10).per(5)
    expect(paginated.per_page).to eq(5)
    expect(paginated.current_page).to eq(2)
  end
end
