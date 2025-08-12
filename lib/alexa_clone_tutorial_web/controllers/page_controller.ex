defmodule AlexaCloneTutorialWeb.PageController do
  use AlexaCloneTutorialWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
