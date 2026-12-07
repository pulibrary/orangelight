# frozen_string_literal: true
require 'rails_helper'

DEFAULT_TIMEOUT = 60

RSpec.describe 'solr connection' do
  def total_timeout_in_seconds(connection)
    open_timeout = connection[:open_timeout] || DEFAULT_TIMEOUT
    write_timeout = connection[:write_timeout] || DEFAULT_TIMEOUT
    read_timeout = connection[:read_timeout] || DEFAULT_TIMEOUT
    open_timeout + write_timeout + read_timeout
  end

  it 'is configured to time out in a reasonable amount of time' do
    rsolr = Blacklight.default_index.connection
    expect(total_timeout_in_seconds(rsolr.options)).to be < 30
  end
end
