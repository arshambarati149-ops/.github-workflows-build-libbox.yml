python3 - <<'PY'
p = "FastVpn/app/src/main/java/com/example/fastvpn/SingBoxVpnService.kt"
s = open(p, encoding="utf-8").read()
marker = "    override fun clearDNSCache() {}\n"
assert marker in s, "marker not found"
if "sendNotification" not in s:
    s = s.replace(marker, marker + "\n    override fun sendNotification(notification: io.nekohasekai.libbox.Notification?) {}\n")
open(p, "w", encoding="utf-8").write(s)
print("patched")
PY
