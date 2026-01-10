class TasksController < ApplicationController

  def index
    @query = params[:q]

    @tasks = Task.order(created_at: :desc)
    
  end

  def show
    @task = Task.find(params[:id])
  end

  def sync_user
    task = Task.find(params[:id])
    Typicode::SyncService.new(1).call

    render Tasks::TableBodyComponent.new(tasks: tasks)
  end
end
