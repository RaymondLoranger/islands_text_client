# Islands Text Client

Text client for the _Game of Islands_.

It’s a game for two players, and each player has a board, which consists of a
grid of one hundred squares. The grid is labeled with the numbers 1 through
10 across the top for the columns and down the left side for the rows. Each
square is named by its coordinates of the form (row, column).

The players cannot see each other’s boards.

The players have matching sets of islands of various shapes and sizes, which
they place on their own boards.

| Island                          | Symbol | Squares |        Shape        |
| ------------------------------- | :----: | :-----: | :-----------------: |
| &nbsp;&nbsp;&nbsp;&nbsp;Atoll   |   a    |    5    |   ![atoll][atoll]   |
| &nbsp;&nbsp;&nbsp;&nbsp;S-Shape |   s    |    4    | ![s-shape][s-shape] |
| &nbsp;&nbsp;&nbsp;&nbsp;L-Shape |   l    |    4    | ![l-shape][l-shape] |
| &nbsp;&nbsp;&nbsp;&nbsp;Square  |   q    |    4    |  ![square][square]  |
| &nbsp;&nbsp;&nbsp;&nbsp;Dot     |   d    |    1    |     ![dot][dot]     |

The players can move the islands around as much as they like until they say
that they are set. After that, the islands must stay where they are for the
rest of the game.

Once both players have set their islands, they take turns guessing squares
on their opponent’s board, trying to find the islands. For every correct guess,
we plant a palm tree on the island at that square. When all the squares
of an island have palm trees, the island is forested.

The first player to forest all of her opponent’s islands is the winner.

##### Inspired by the book [Functional Web Development](https://pragprog.com/titles/lhelph/functional-web-development-with-elixir-otp-and-phoenix/) by Lance Halvorsen.

##### Also inspired by the course [Elixir for Programmers](https://codestool.coding-gnome.com/courses/elixir-for-programmers) by Dave Thomas.

## Usage

To play the _Game of Islands_, clone and compile both repositories:

```bash
git clone https://github.com/RaymondLoranger/islands_engine
cd islands_engine
mix deps.get && mix compile
```

```bash
git clone https://github.com/RaymondLoranger/islands_text_client
cd islands_text_client
mix deps.get && mix compile
```

App `:islands_engine` must run on node `:islands_engine@<hostname>`, where
`<hostname>` is your full host name for long names or its first segment for
short names.

> **Platform note:**
> The examples below use Windows `cmd` syntax (`set "VAR=value" && iex ...`).
> On macOS or Linux, set environment variables inline (`MIX_ENV=dev iex ...`).
> In long-name commands, replace `rays.supratech.ca` with your own host name.


### Short names

Start the engine node:

```bash
cd islands_engine
iex --sname islands_engine -S mix
:observer.start # optional
```

Player1 starts a game from another node:

```bash
cd islands_text_client
set "MIX_ENV=dev" && iex --sname client1 -S mix
Islands.Text.Client.start("Eden", "Adam", :m)
```

Player2 joins from a third node:

```bash
cd islands_text_client
set "MIX_ENV=dev" && iex --sname client2 -S mix
Islands.Text.Client.join("Eden", "Eve", :f)
```

### Long names

Start the engine node:

```bash
cd islands_engine
iex --name islands_engine@rays.supratech.ca -S mix
:observer.start # optional
```

Player1 starts a game from another node:

```bash
cd islands_text_client
set "MIX_ENV=prod" && iex --name client1@rays.supratech.ca -S mix
Islands.Text.Client.start("Eden", "Adam", :m)
```

Player2 joins from a third node:

```bash
cd islands_text_client
set "MIX_ENV=prod" && iex --name client2@rays.supratech.ca -S mix
Islands.Text.Client.join("Eden", "Eve", :f)
```

### Custom engine host or runtime distribution

**Remote machine:**

Set `ENGINE_NODE` before starting `iex` to override the default host.
For example:

```bash
set "ENGINE_NODE=islands_engine@other.host.com"
```

Both nodes must still use the same naming mode, namely:

- `--sname`
- `--name`

**Enabling distribution inside `iex`:**

If you launch `iex -S mix` without `--sname` or `--name`, start distribution
before calling `start/4` or `join/4` using either:

- `Node.start(:client1, :shortnames)`
- `Node.start(:"client1@rays.supratech.ca", :longnames)`

## Notes

Pass `mode: :auto` and `pause: <ms>` (in milliseconds) to automate moves:

```bash
cd islands_text_client
iex --sname client1 -S mix
Islands.Text.Client.start("Eden", "Adam", :m, mode: :auto, pause: 5000)
```

```bash
cd islands_text_client
iex --sname client2 -S mix
Islands.Text.Client.join("Eden", "Eve", :f, mode: :auto, pause: 3000)
```

The defaults are `mode: :manual` and `pause: 0` milliseconds.
Players may mix manual and auto modes freely.

## Video

This video shows a game initially in manual mode and then switched to auto mode:

[![Game of Islands - Video][video]][video-link]

[atoll]: assets/atoll.png
[s-shape]: assets/s-shape.png
[l-shape]: assets/l-shape.png
[square]: assets/square.png
[dot]: assets/dot.png
[video]: assets/video.jpg
[video-link]: https://photos.app.goo.gl/q2AvWisHL3Q6kcER9
