module("luci.controller.mactodong", package.seeall)

function index()
	if not nixio.fs.access("/etc/config/mactodong") then
		return
	end

	entry({"admin", "services", "mactodong"}, cbi("mactodong"), _("MacTodong"), 60).dependent = true
end
