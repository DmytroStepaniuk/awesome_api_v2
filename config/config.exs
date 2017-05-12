# This file is responsible for configuring your application
# and its dependencies with the aid of the Mix.Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.
use Mix.Config

# General application configuration
config :awesome_api_v2,
  ecto_repos: [AwesomeApiV2.Repo]

# Configures the endpoint
config :awesome_api_v2, AwesomeApiV2.Endpoint,
  url: [host: "localhost"],
  secret_key_base: "NNae+KHj8/Wf+luSEoELCdQsFu63FhInmS0px4UEdofGUd2BqOamXNI0HIlttpgB",
  render_errors: [
    view: AwesomeApiV2.ErrorView,
    accepts: ~w(html json)
  ],
  pubsub: [
    name: AwesomeApiV2.PubSub,
    adapter: Phoenix.PubSub.PG2
  ]

# Configures Elixir's Logger
config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{Mix.env}.exs"

#
# EXQ
#
config :exq,
  name:                   Exq,
  host:                   "127.0.0.1",
  port:                   6379,
  # password:              "optional_redis_auth",
  namespace:              "exq",
  concurrency:            1, #:infinite,
  queues:                 ["default, mailers"], # [{"default", 10_000}, {"mailers", 10}]
  poll_timeout:           50,
  scheduler_poll_timeout: 200,
  scheduler_enable:       true,
  max_retries:            25,
  shutdown_timeout:       5000,
  start_on_application:   true



config :awesome_api_v2, AwesomeApiV2.Mailer,
  adapter:  Bamboo.SMTPAdapter,
  # adapter:  Bamboo.LocalAdapter,
  server:   "smtp.gmail.com",
  port:     587, # 1025,
  username: "dev@mlsdev.com", # SYSTEM.get_env("SMTP_USERNAME"),
  password: "mD92]#H'",       # SYSTEM.get_env("SMTP_PASSWORD"),
  tls:      :always,# :if_available, # can be `:always` or `:never`
  ssl:      false, # can be `true`
  retries:  1
