require "rack"
require "open3"

class App
  def call(env)
    req = Rack::Request.new(env)
    case req.path
    when "/ping"
      # Note: host is passed safely (no shell interpretation) via Open3.capture3.
      host = req.params["host"] || "127.0.0.1"
      stdout, _stderr, _status = Open3.capture3("ping", "-c", "1", host)
      out = stdout
      [200, { "content-type" => "text/plain" }, [out]]
    else
      [200, { "content-type" => "text/plain" }, ["dogfood-ruby: intentionally vulnerable sample app"]]
    end
  end
end
