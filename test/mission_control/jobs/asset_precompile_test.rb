require "test_helper"

class MissionControl::Jobs::AssetPrecompileTest < ActiveSupport::TestCase
  test "precompiled mission control assets exist" do
    assets = Rails.application.config.assets.precompile.grep(%r{\Amission_control/jobs/})

    assert_not_empty assets

    assets.each do |asset|
      assert MissionControl::Jobs::Engine.root.join("app/assets/stylesheets", asset).file?, "#{asset} is precompiled but doesn't exist"
    end
  end
end
