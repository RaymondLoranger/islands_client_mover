# ┌─────────────────────────────────────────────────────────────────┐
# │ Inspired by the course "Elixir for Programmers" by Dave Thomas. │
# └─────────────────────────────────────────────────────────────────┘
defmodule Islands.Client.Mover do
  @moduledoc """
  Lets a player make a move in the _Game of Islands_.

  ##### Inspired by the course [Elixir for Programmers](https://codestool.coding-gnome.com/courses/elixir-for-programmers) by Dave Thomas.
  """

  alias Islands.Client.{IslandType, State}
  alias Islands.Engine

  @col_range 1..10
  @row_range 1..10
  @island_type_codes ["a", "d", "l", "s", "q"]

  @doc """
  Executes the current move in `state` and returns the updated state.
  """
  @spec make_move(State.t()) :: State.t()
  def make_move(
        %State{
          game_name: game_name,
          player_id: player_id,
          move: [code, row, col]
        } = state
      )
      when code in @island_type_codes and row in @row_range and
             col in @col_range do
    island_type = IslandType.new(code)
    tally = Engine.position_island(game_name, player_id, island_type, row, col)
    %{state | tally: tally}
  end

  def make_move(
        %State{game_name: game_name, player_id: player_id, move: ["all"]} =
          state
      ) do
    %{state | tally: Engine.position_all_islands(game_name, player_id)}
  end

  def make_move(
        %State{game_name: game_name, player_id: player_id, move: [row, col]} =
          state
      )
      when row in @row_range and col in @col_range do
    %{state | tally: Engine.guess_coord(game_name, player_id, row, col)}
  end

  def make_move(
        %State{game_name: game_name, player_id: player_id, move: ["set"]} =
          state
      ) do
    %{state | tally: Engine.set_islands(game_name, player_id)}
  end

  def make_move(
        %State{game_name: game_name, player_id: player_id, move: ["stop"]} =
          state
      ) do
    %{state | tally: Engine.stop_game(game_name, player_id)}
  end
end
