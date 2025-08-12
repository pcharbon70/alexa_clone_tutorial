defmodule AlexaCloneTutorial.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      AlexaCloneTutorialWeb.Telemetry,
      AlexaCloneTutorial.Repo,
      {DNSCluster, query: Application.get_env(:alexa_clone_tutorial, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: AlexaCloneTutorial.PubSub},
      # Start a worker by calling: AlexaCloneTutorial.Worker.start_link(arg)
      # {AlexaCloneTutorial.Worker, arg},
      # Start to serve requests, typically the last entry
      AlexaCloneTutorialWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: AlexaCloneTutorial.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    AlexaCloneTutorialWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
