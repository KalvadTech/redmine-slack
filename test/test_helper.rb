# frozen_string_literal: true

require File.expand_path('../../../test/test_helper', __dir__)
require 'minitest/mock'

module RedmineKalvadSlack
  class TestCase < ActiveSupport::TestCase
    self.fixture_paths = fixture_paths + [File.expand_path('fixtures', __dir__)]
  end
end
