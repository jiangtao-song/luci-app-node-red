module("luci.controller.node-red", package.seeall)

function index()
	if not nixio.fs.access("/etc/init.d/node-red") then
		return
	end
	local page = entry({"admin", "services", "node-red"}, cbi("node-red/node-red"), "Node-RED", 62)
	page.dependent = true

	entry({"rpc", "luci", "node-red", "status"}, rpc.call("node-red.status"))
	entry({"rpc", "luci", "node-red", "start"}, rpc.call("node-red.start"))
	entry({"rpc", "luci", "node-red", "stop"}, rpc.call("node-red.stop"))
end

local rpc = luci.rpc

function rpc.node-red.status()
	return {
		running = nixio.util.find_proc("node-red") ~= nil
	}
end

function rpc.node-red.start()
	nixio.util.exec("/etc/init.d/node-red start")
	return {}
end

function rpc.node-red.stop()
	nixio.util.exec("/etc/init.d/node-red stop")
	return {}
end
