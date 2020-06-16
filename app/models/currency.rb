# frozen_string_literal: true

class Currency < ApplicationRecord
  validates :code, :rate_cents, :date, :base_code, presence: true
  scope :covering, ->(beginning_on:, ending_on:) { where(date: beginning_on..ending_on) }
end
