require "test_helper"

class TaskTest < ActiveSupport::TestCase
  test "is valid with valid attributes" do
    task = Task.new(title: "Test task", completed: false)
    assert task.valid?
  end

  test "is invalid without title" do
    task = Task.new(completed: false)
    assert_not task.valid?
  end
end