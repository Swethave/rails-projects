class TasksController < ApplicationController
  before_action :set_column
  before_action :set_task, only: %i[show edit update destroy]
  def new
    @task = @column.tasks.new
  end

  def create
    @task = @column.tasks.new(task_params)

    if @task.save
      redirect_to root_path
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @task.update(task_params)
      redirect_to root_path
    else
      render :edit
    end
  end

  def destroy
    @task.destroy
    redirect_to root_path
  end

  private

  def set_column
    @column = Column.find(params[:column_id])
  end

  def set_task
    @task = @column.tasks.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :description)
  end
end