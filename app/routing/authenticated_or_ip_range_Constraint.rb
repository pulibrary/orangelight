# frozen_string_literal: true
require 'ipaddr'

class AuthenticatedOrIpRangeConstraint
  def initialize
    # @ranges = ["::1/128"].map { |range| IPAddr.new(range) }
    @ranges = ["130.0.0.1/15"].map { |range| IPAddr.new(range) }
  end

  def matches?(request)
    match_ip?(request) || logged_in?(request)
  end

  def match_ip?(request)
    ip = IPAddr.new(request.remote_ip)
    @ranges.any? { |range| range.include?(ip) }
  rescue IPAddr::InvalidAddressError
    false
  end

  def logged_in?(request)
    request.env['warden']&.user.present?
  end
end
