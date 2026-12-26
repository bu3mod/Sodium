import pathlib
p = pathlib.Path("smali-out/smali/xd9.smali")
s = p.read_text()
# MediaSession(Context,String,Bundle) was added in API 26; API22 only has
# (Context,String). Chromium MediaSessionImpl.mediaSessionStateChanged ->
# xd9.<init> crashed with NoSuchMethodError when YouTube playback started
# media session (2026-12-26 21:37, Note II v115). Drop the Bundle arg
# (session-info bundle; extras are set separately via setExtras).
old = "invoke-direct {v1, p1, p2, v0}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)V"
new = "invoke-direct {v1, p1, p2}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V"
assert old in s, "ctor call not found"
s = s.replace(old, new, 1)
p.write_text(s)
print("MediaSession ctor patched to API22 2-arg form")
