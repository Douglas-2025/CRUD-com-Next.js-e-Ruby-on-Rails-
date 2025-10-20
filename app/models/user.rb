class User < ApplicationRecord
  # Validações básicas
  validates :nome, presence: true
  validates :cpf, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true
  validates :senha, presence: true

  # Para segurança, use bcrypt (opcional)
  # has_secure_password
end
