local uci = luci.model.uci.cursor()

m = Map("node-red", translate("Node-RED 可视化流程编辑器"),
	translate("访问编辑器：<a target='_blank' href='http://%s:1880'>http://%s:1880</a>"):format(luci.http.getenv("SERVER_NAME"), luci.http.getenv("SERVER_NAME")))

s = m:section(NamedSection, "cfg", "global", translate("服务设置"))
s.addremove = false

o = s:option(Flag, "enable", translate("开机自启"))
o.rmempty = false
o.default = 0

o = s:option(Value, "port", translate("监听端口"))
o.default = "1880"
o.datatype = "port"

return m
