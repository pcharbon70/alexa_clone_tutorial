defmodule AlexaCloneTutorial.Repo do
  use Ecto.Repo,
    otp_app: :alexa_clone_tutorial,
    adapter: Ecto.Adapters.Postgres
end
