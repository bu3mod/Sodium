import subprocess
out=subprocess.check_output(["readelf","--dyn-syms","-W","chromium-1782418/x/lib/armeabi-v7a/libchrome.so"],text=True)
missing=set(l.strip().split("@")[0] for l in open("logs/libchrome-missing-symbols.txt"))
funcs=[]; objs=[]
for line in out.splitlines():
    p=line.split()
    if len(p)>=8 and p[7].split("@")[0] in missing and p[4]=="GLOBAL":
        name=p[7].split("@")[0]
        if p[3]=="FUNC": funcs.append(name)
        elif p[3]=="OBJECT": objs.append(name)
print(len(funcs),"funcs",len(objs),"objs")
special=set("""__tls_get_addr __cxa_thread_atexit_impl __register_atfork __system_property_read_callback
android_get_device_api_level __gnu_strerror_r getrandom posix_spawn posix_spawnp process_vm_readv
mallopt posix_madvise funopen64 android_res_nquery android_res_nresult
__memchr_chk __poll_chk __pread_chk __pread64_chk __pwrite_chk __pwrite64_chk __readlink_chk
__sendto_chk __write_chk __fwrite_chk ASensorManager_getInstanceForPackage
AAudio_createStreamBuilder AAudioStreamBuilder_openStream AAudio_convertResultToText AAudio_convertStreamStateToText
AStatus_isOk AStatus_newOk AStatus_fromStatus AIBinder_isRemote""".split())
lines=[]
lines.append("/* generated stubs */")
for name in sorted(set(funcs)-special):
    # status-returning prefixes: return -1
    if name.startswith(("AAudio","AHardwareBuffer_","AImage","AParcel_","AIBinder_","ASurface","AMedia","AFont_","ASystemFont","ASharedMemory")):
        # pointer-returning ones should return 0; heuristic by verb
        if any(k in name for k in ["_create","_open","_next","_getWindow","_getHardwareBuffer","_getName","_getInputFormat","_getBufferFormat","_getLocale","_getFontFilePath","_new","_promote","_getUserData","_prepareTransaction","_fromHardwareBuffer","_toSurface","_getASurfaceControls"]):
            lines.append(f"void* {name}(){{return 0;}}")
        else:
            lines.append(f"long {name}(){{return -1;}}")
    else:
        lines.append(f"long {name}(){{return 0;}}")
for name in sorted(set(objs)):
    if name.startswith("AMEDIAFORMAT"):
        lines.append(f"const char* {name}=\"{name.lower()}\";")
    elif name in ("in6addr_any","in6addr_loopback"):
        lines.append(f"unsigned char {name}[16]={{0}};")
    else:
        lines.append(f"void* {name}=0;")
open("native-shim/stubs.c","w").write("\n".join(lines)+"\n")
print("stubs written")
