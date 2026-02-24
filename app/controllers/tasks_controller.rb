class TasksController < ApplicationController
  def index
    @tasks = Task.all
  end

  def show
    @task = Task.find(params[:id])
  end


  # empty template for forms
  def new
    @task = Task.new
  end

  # data save from form
  def create
    @task = Task.new(task_params)
    @task.save
    # after saving overview
    redirect_to tasks_path
  end

  # brain update for 6.
  def edit
    @task = Task.find(params[:id])
  end

  def update
    @task = Task.find(params[:id])
    @task.update(task_params)
    redirect_to tasks_path
  end

  def destroy
    @task = Task.find(params[:id])
    @task.destroy
    # back to the roots xD (list)...
    redirect_to tasks_path, status: :see_other
  end

  private

  # security / bouncer
  def task_params
    params.require(:task).permit(:title, :details, :completed)
  end
end
