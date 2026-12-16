module Api
  module V1
    module Customers
      module Auth
        class PasswordsController < ApplicationController
          def create
            Customer.send_reset_password_instructions(
              email: params.require(:customer).require(:email)
            )

            render json: {
              message: 'Password reset instructions have been sent.'
            }, status: :ok
          end

          # リセットトークン検証
          def validate
            customer = Customer.with_reset_password_token(
              params.require(:reset_password_token)
            )

            if customer&.reset_password_period_valid?
              head :no_content
            else
              head :unprocessable_entity
            end
          end

          def update
            customer = Customer.reset_password_by_token(
              password_params
            )

            if customer.errors.empty?
              render json: {
                message: 'Password has been successfully updated.'
              }, status: :ok
            else
              # エラー処理
            end
          end

          private

          def password_params
            params.require(:customer).permit(
              :email,
              :reset_password_token,
              :password,
              :password_confirmation
            )
          end
        end
      end
    end
  end
end
