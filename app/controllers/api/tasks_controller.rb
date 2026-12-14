
module Api
  class TasksController < ApplicationController

    # GET /api/tasks
    # Display all tasks for admin and own tasks for user
    def index
      tasks = current_user.admin? ? Task.all : current_user.tasks

      render json: {
        message: "Tasks fetched successfully",
        tasks: tasks.map do |task|
          {
            id: task.id,
            title: task.title,
            description: task.description,
            status: task.status,
            priority: task.priority,
            due_date: task.due_date,
            user_id: task.user_id
          }
        end
      }, status: :ok
    end

    # GET /api/tasks/:id
    # Display a single task
    def show
      task = find_task

      render json: {
        message: "Task found successfully",
        task: {
          id: task.id,
          title: task.title,
          description: task.description,
          status: task.status,
          priority: task.priority,
          due_date: task.due_date,
          user_id: task.user_id
        }
      }, status: :ok
    end

    # POST /api/tasks
    # Create a new task
    def create
      task = current_user.tasks.build(task_params)

      if task.save
        render json: {
          message: "Task created successfully",
          task: {
            id: task.id,
            title: task.title,
            description: task.description,
            status: task.status,
            priority: task.priority,
            due_date: task.due_date,
            user_id: task.user_id
          }
        }, status: :created
      else
        render json: {
          errors: task.errors.full_messages
        }, status: :unprocessable_entity
      end
    end

    # PATCH /api/tasks/:id
    # Update an existing task
    def update
      task = find_task

      if task.update(task_params)
        render json: {
          message: "Task updated successfully",
          task: {
            id: task.id,
            title: task.title,
            description: task.description,
            status: task.status,
            priority: task.priority,
            due_date: task.due_date,
            user_id: task.user_id
          }
        }, status: :ok
      else
        render json: {
          errors: task.errors.full_messages
        }, status: :unprocessable_entity
      end
    end

    # DELETE /api/tasks/:id
    # Delete an existing task
    def destroy
      task = find_task
      task.destroy

      render json: {
        message: "Task deleted successfully"
      }, status: :ok
    end

    private

    # Strong parameters
    def task_params
      params.permit(
        :title,
        :description,
        :status,
        :priority,
        :due_date
      )
    end

    # Find task based on user role
    def find_task
      if current_user.admin?
        Task.find(params[:id])
      else
        current_user.tasks.find(params[:id])
      end
    end

  end
end
