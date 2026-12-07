local sys = require "luci.sys"

m = Map("mactodong", translate("MacTodong - MAC Address Locker"),
	translate("Kunci MAC Address untuk USB-to-LAN (USB 1 Input = eth1, USB 2 Output = eth2) dan Modem Rakitan agar tidak berubah atau tertukar saat reboot.") ..
	"<br /><br /><strong>" .. translate("Status Interface Saat Ini:") .. "</strong><pre>" ..
	luci.util.pcdata(sys.exec("/usr/bin/mactodong show 2>/dev/null")) .. "</pre>")

s = m:section(NamedSection, "global", "mactodong", translate("Pengaturan Global"))
s.anonymous = true

o = s:option(Flag, "enabled", translate("Aktifkan MacTodong"))
o.rmempty = false
o.default = "1"

i = m:section(TypedSection, "interface", translate("Daftar Interface Terkunci"))
i.addremove = true
i.anonymous = false
i.template = "cbi/tblsection"

en = i:option(Flag, "enabled", translate("Kunci MAC"))
en.rmempty = false
en.default = "0"

mac = i:option(Value, "mac", translate("Target MAC Address"))
mac.datatype = "macaddr"
mac.placeholder = "AA:BB:CC:DD:EE:FF"
mac.rmempty = true

function m.on_after_commit(self)
	sys.call("/etc/init.d/mactodong restart >/dev/null 2>&1 &")
end

return m
