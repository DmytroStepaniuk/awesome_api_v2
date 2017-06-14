defmodule AwesomeApiV2.Mixfile do
  use Mix.Project

  def project do
    [
      app:             :awesome_api_v2,
      version:         "0.0.6",
      elixir:          "~> 1.4",
      elixirc_paths:   elixirc_paths(Mix.env),
      compilers:       [:phoenix, :gettext] ++ Mix.compilers,
      build_embedded:  Mix.env == :prod,
      start_permanent: Mix.env == :prod,
      aliases:         aliases(),
      deps:            deps()
    ]
  end

  # Configuration for the OTP application.
  #
  # Type `mix help compile.app` for more information.
  def application do
    [
      mod: {AwesomeApiV2.Application, []},
      extra_applications: [
        :phoenix,
        :phoenix_pubsub,
        :cowboy,
        :logger,
        :gettext,
        :phoenix_ecto,
        :postgrex,
        :comeonin,
        :exq,
        :exq_ui,
        :bamboo,
        :bamboo_smtp,
        :scrivener_ecto,
        :cors_plug,
        :crutches,
        :elixir_make,
        :phoenix_html,
        :secure_random,
        :edeliver,
        :ex_aws,
        :hackney,
        :poison,
        :arc,
        :arc_ecto,
        :amqp
      ]
    ]
  end

  # Specifies which paths to compile per environment.
  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_),     do: ["lib"]

  # Specifies your project dependencies.
  #
  # Type `mix help deps` for examples and options.
  defp deps do
    [
      {:phoenix,             "~> 1.3.0-rc"},          #
      {:phoenix_pubsub,      ">= 0.0.0"},             #
      {:phoenix_ecto,        ">= 0.0.0"},             #
      {:phoenix_html,        "~> 2.6"},               #
      {:phoenix_live_reload, "~> 1.0", only: :dev},   # recompile assets on files changin
      {:postgrex,            ">= 0.0.0"},             #
      {:gettext,             ">= 0.0.0"},             #
      {:cowboy,              "~> 1.0"},               # SERVER
      {:comeonin,            ">= 0.0.0"},             #
      {:crutches,            "~> 1.0.0"},             #
      {:cors_plug,           "~> 1.2"},               #
      {:secure_random,       "~> 0.2"},               # SecureRandom
      {:exq,                 "~> 0.9"},               # background processing
      {:exq_ui,              "~> 0.9"},               # web ui for exq
      {:bamboo,              ">= 0.0.0"},             # smtp
      {:bamboo_smtp,         "~> 1.3.0"},             # smtp
      {:scrivener_ecto,      "~> 1.0"},               # ?
      {:edeliver,            "~> 1.4.2"},             # deployment (rel/config.exs)
      {:distillery,          ">= 0.8.0", warn_missing: false}, # mix release
      {:arc,                 "~> 0.8.0"},             # image processing and storing
      {:arc_ecto,            "~> 0.7.0"},             # deals with attachments inside ecto model
      {:ex_aws,              "~> 1.1"},               # aws client
      {:hackney,             "~> 1.6"},               # ?
      #
      # ATTENTION! overrided!
      #
      {:poison,              "~> 3.1", override: true}, # Poison is a new JSON library for Elixir focusing on wicked-fast speed without sacrificing simplicity, completeness, or correctness.
      {:sweet_xml,           "~> 0.6"},               # some depency?
      {:inflex,              "~> 1.8.1"},             # An Elixir library for handling word inflections.
      {:phoenix_swagger,     "~> 0.6.2"},             # super-duper swagger documentation provided by elixir lang O_o
      {:ex_json_schema,      "~> 0.5"},               # optional
      {:amqp,                "~> 0.2.2"}              # see lib/mq to check the idea of micro-services architecture
    ]
  end

  # Aliases are shortcuts or tasks specific to the current project.
  # For example, to create, migrate and run the seeds file at once:
  #
  #     $ mix ecto.setup
  #
  # See the documentation for `Mix` for more info on aliases.
  defp aliases do
    [
      "ecto.setup": [
        "ecto.create",
        "ecto.migrate",
        "run priv/repo/seeds.exs"
      ],
      "ecto.reset": [
        "ecto.drop",
        "ecto.setup"
        ],
      "test": [
        "ecto.create --quiet",
        "ecto.migrate", "test"
      ],
      "swagger": ["phx.swagger.generate priv/static/swagger.json"]
    ]
  end
end
