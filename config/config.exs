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
  render_errors: [view: AwesomeApiV2.ErrorView, accepts: ~w(html json)],
  pubsub: [name: AwesomeApiV2.PubSub,
           adapter: Phoenix.PubSub.PG2]

# Configures Elixir's Logger
config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{Mix.env}.exs"
