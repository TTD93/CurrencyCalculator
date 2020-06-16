# frozen_string_literal: true

class DashboardController < ApplicationController
  def index
    render template: 'dashboard/index'
  end
end
