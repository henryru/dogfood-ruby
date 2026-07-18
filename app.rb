require "rack"
require "shellwords"

class App
  def call(env)
    req = Rack::Request.new(env)
    case req.path
    when "/ping"
      # Intentionally vulnerable: user-controlled host flows into a shell.
      host = req.params["host"] || "127.0.0.1"
      out = `ping -c 1 #{Shellwords.shellescape(host)}`
      [200, { "content-type" => "text/plain" }, [out]]
    else
      [200, { "content-type" => "text/plain" }, ["dogfood-ruby: intentionally vulnerable sample app"]]
    end
  end
end
