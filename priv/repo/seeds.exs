# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     App.Repo.insert!(%App.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

# use Gettext, backend: AppWeb.Gettext

# [
#   %{name: {gettext("Mercury")}, distance: {gettext("0.39")}, orbital_period: {gettext("0.24")}},
#   %{name: {gettext("Venus")}, distance: {gettext("0.72")}, orbital_period: {gettext("0.61")}},
#   %{name: {gettext("Earth")}, distance: {gettext("1.0")}, orbital_period: {gettext("1.0")}},
#   %{name: {gettext("Mars")}, distance: {gettext("1.52")}, orbital_period: {gettext("1.88")}},
#   %{name: {gettext("Jupiter")}, distance: {gettext("5.02")}, orbital_period: {gettext("11.86")}},
#   %{name: {gettext("Saturn")}, distance: {gettext("9.54")}, orbital_period: {gettext("29.46")}},
#   %{name: {gettext("Uranus")}, distance: {gettext("19.18")}, orbital_period: {gettext("84.01")}},
#   %{name: {gettext("Neptune")}, distance: {gettext("30.06")}, orbital_period: {gettext("164.8")}}
# ] |> Enum.each(&App.Planets.create_planet(&1))
