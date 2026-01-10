# frozen_string_literal: true

class TaskTableBodyComponent < ViewComponent::Base
  def initialize(tasks:)
    @tasks = tasks
  end
end
