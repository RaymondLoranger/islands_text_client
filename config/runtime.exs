import Config

# App `:islands_engine` must run on node `:islands_engine@<hostname>` where
# `<hostname>` is either the full host name if long names are used, or the first
# segment of the full host name if short names are used.

# `ENGINE_NODE` examples:
#  1. Long names used  => "islands_engine@rays.supratech.ca"
#  2. Short names used => "islands_engine@rays"
engine_node =
  with nil <- System.get_env("ENGINE_NODE"),
       :nonode@nohost <- Node.self() do
    # Distribution not enabled in client?
    # Then provide a sensible fallback to allow:
    # 1. Running `mix test`, `iex -S mix`, etc.
    # 2. Later enabling distribution via either:
    #    - `Node.start(:client, :shortnames)`
    #    - `Node.start(:"client@rays.supratech.ca", :longnames)`
    host =
      if config_env() == :prod do
        # File `hosts` must map the host IP address to the full host name:
        # - On Windows     => `C:\Windows\System32\Drivers\etc\hosts`
        # - On macOS/Linux => `/etc/hosts`
        # Example entry    => `<ip-address> rays.supratech.ca`
        #
        # For example => ~c"rays.supratech.ca"
        :net_adm.localhost()
      else
        # For example => ~c"rays"
        {:ok, name} = :inet.gethostname()
        name
      end

    :"islands_engine@#{host}"
  else
    # In case environment variable `ENGINE_NODE` is specified.
    node when is_binary(node) ->
      String.to_atom(node)

    # In case this node was started with `--name` or `--sname`.
    node when is_atom(node) ->
      [_, host] = node |> Atom.to_string() |> String.split("@")
      :"islands_engine@#{host}"
  end

config :islands_text_client, engine_node: engine_node
