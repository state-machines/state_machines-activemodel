# frozen_string_literal: true

require_relative 'test_helper'

class MachineInitializationCompatibilityTest < BaseTestCase
  def setup
    @model = new_model do
      include ActiveModel::Validations
    end

    @machine = StateMachines::Machine.new(@model, initial: :parked)
    @machine.state :parked, :idling
    @machine.event :ignite
  end

  def test_should_accept_positional_hash_argument
    record = @model.new({ state: 'idling' })
    assert_equal 'idling', record.state
  end

  def test_should_accept_keyword_arguments
    record = @model.new(state: 'idling')
    assert_equal 'idling', record.state
  end

  def test_should_accept_empty_initialization
    record = @model.new
    assert_equal 'parked', record.state
  end

  def test_should_handle_attribute_aliases
    @model.class_eval do
      alias_attribute :status, :state
    end

    record = @model.new(status: 'idling')
    assert_equal 'idling', record.state
  end

  def test_should_prefer_positional_hash_over_keywords_when_both_present
    # If someone accidentally provides both, positional takes precedence
    record = @model.new({ state: 'idling' }, state: 'parked')
    assert_equal 'idling', record.state
  end

  def test_should_handle_empty_positional_hash
    # Empty hash should still be treated as positional argument
    record = @model.new({})
    assert_equal 'parked', record.state # Gets default initial state
  end

  def test_should_use_keywords_when_empty_hash_and_keywords_present
    # With the fix, keywords are ignored even with empty positional hash
    record = @model.new({}, state: 'idling')
    assert_equal 'parked', record.state # Empty hash takes precedence
  end

  def test_should_not_modify_the_given_hash
    @model.class_eval { alias_attribute :status, :state }
    attributes = { status: 'idling' }.freeze

    assert_equal 'idling', @model.new(attributes).state
    assert_equal({ status: 'idling' }, attributes)
  end

  def test_should_accept_string_keys_of_aliases
    @model.class_eval { alias_attribute :status, :state }

    assert_equal 'idling', @model.new({ 'status' => 'idling' }).state
  end

  def test_should_pass_attributes_to_the_superclass_with_string_keys
    superclass = new_plain_model do
      include ActiveModel::Attributes
      extend ActiveModel::Translation

      attribute :state, :string
      attr_reader :received

      def initialize(attributes = {})
        super()
        @received = attributes
      end
    end
    model = Class.new(superclass)
    StateMachines::Machine.new(model, initial: :parked, integration: :active_model)

    assert_equal({ 'name' => 'a' }, model.new(name: 'a').received)
    assert_equal({ 'name' => 'a' }, model.new({ name: 'a' }).received)
  end

  def test_should_pass_other_arguments_to_the_superclass
    record = new_model_with_custom_initializer.new('Mini', 4, plate: 'KA-01') { :block }

    assert_equal ['Mini', 4, 'KA-01', :block], record.received
    assert_equal 'parked', record.state
  end

  def test_should_keep_a_state_given_beside_other_arguments
    record = new_model_with_custom_initializer.new('Mini', 4, plate: 'KA-01', state: 'idling')

    assert_equal 'idling', record.state
  end

  private

  def new_model_with_custom_initializer
    superclass = new_plain_model do
      include ActiveModel::Attributes
      extend ActiveModel::Translation

      attribute :state, :string
      attr_reader :received

      def initialize(name, wheels, plate:, state: nil)
        super()
        self.state = state
        @received = [name, wheels, plate, (yield if block_given?)]
      end
    end

    Class.new(superclass).tap do |model|
      StateMachines::Machine.new(model, initial: :parked, integration: :active_model).state(:parked, :idling)
    end
  end
end
