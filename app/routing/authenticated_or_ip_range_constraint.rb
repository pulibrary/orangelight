# frozen_string_literal: true
require 'ipaddr'

# This class lets us limit who can access an route so
# we can filter out bot traffic from APIs with restrictions or limits
class AuthenticatedOrIpRangeConstraint
  def initialize
    @ranges = Rails.application.config_for(:orangelight)['local_network_ip_ranges']
                   .map { |range| IPAddr.new(range) }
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
