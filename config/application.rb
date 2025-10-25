require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module MyArticle
  class Application < Rails::Application
    config.load_defaults 8.0
    config.autoload_lib(ignore: %w[assets tasks])

    # ✅ 日本語化設定（ここだけでOK）
    config.i18n.default_locale = :ja
  end
end
