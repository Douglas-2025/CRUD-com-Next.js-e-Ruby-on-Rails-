class UsersController < ApplicationController
  # GET /users
  def index
    users = User.all
    render json: users
  end

  # POST /users
  def create
    user = User.new(user_params)
    if user.save
      render json: { message: 'Usuário criado com sucesso!', user_id: user.id }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # POST /login
  def login
    user = User.find_by(cpf: params[:cpf])
    if user && user.senha == params[:senha] # ou use authenticate se usar bcrypt
      render json: { message: 'Login OK', user_id: user.id }
    else
      render json: { message: 'CPF ou senha inválidos' }, status: :unauthorized
    end
  end

  private

  def user_params
    params.permit(:nome, :cpf, :email, :senha)
  end
end
