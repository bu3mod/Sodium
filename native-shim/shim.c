typedef unsigned int size_t; typedef int ssize_t; typedef long off_t; typedef unsigned int uint32_t;
#define NULL ((void*)0)
extern void* malloc(size_t); extern void* calloc(size_t,size_t); extern void free(void*);
extern void* memalign(size_t,size_t); extern void* memset(void*,int,size_t);
extern void* memcpy(void*,const void*,size_t); extern size_t strlen(const char*); extern char* strerror(int);
extern int open(const char*,int,...); extern ssize_t read(int,void*,size_t); extern ssize_t write(int,const void*,size_t);
extern int close(int); extern ssize_t pread(int,void*,size_t,off_t); extern ssize_t pwrite(int,const void*,size_t,off_t);
extern ssize_t readlink(const char*,char*,size_t); extern void* memchr(const void*,int,size_t);
extern int madvise(void*,size_t,int); extern int* __errno(void);
#define errno (*__errno())
typedef unsigned long pthread_key_t; typedef struct { int __private[1]; } pthread_once_t;
#define PTHREAD_ONCE_INIT {0}
extern int pthread_key_create(pthread_key_t*,void(*)(void*));
extern int pthread_once(pthread_once_t*,void(*)(void));
extern void* pthread_getspecific(pthread_key_t);
extern int pthread_setspecific(pthread_key_t,const void*);
struct iovec { void* iov_base; size_t iov_len; };
extern int __system_property_read(const void* pi, char* name, char* value);
extern unsigned int __system_property_serial(const void* pi);
extern void* ASensorManager_getInstance(void);
extern int __android_log_print(int,const char*,const char*,...);
void __system_property_read_callback(const void* pi, void (*cb)(void*, const char*, const char*, uint32_t), void* cookie){
  char name[64]; char value[128];
  int len = __system_property_read(pi, name, value);
  if (len >= 0 && cb) cb(cookie, name, value, __system_property_serial(pi));
}
int __register_atfork(void (*a)(void), void (*b)(void), void (*c)(void), void* d){ (void)a;(void)b;(void)c;(void)d; return 0; }
/* TLS for libchrome PT_TLS: memsz 0x750, filesz 0x94 */
static const unsigned char tls_init[0x94] = {
255,255,255,255,255,255,255,255,1,0,0,0,0,0,0,0,8,0,0,0,223,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,1,2,0,0,240,35,136,7,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,79,0,142,0,0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,255,255,255,255,1,0,0,0,255,255,255,255,255,255,255,255,4,0,0,64
};
static pthread_key_t tls_key;
static pthread_once_t tls_once = PTHREAD_ONCE_INIT;
static void tls_destroy(void* p){ free(p); }
static void tls_make_key(void){ pthread_key_create(&tls_key, tls_destroy); }
void* __tls_get_addr(void* ti){
  pthread_once(&tls_once, tls_make_key);
  unsigned char* block = (unsigned char*)pthread_getspecific(tls_key);
  if (!block){
    block = (unsigned char*)memalign(64, 0x750 + 0x40); if (block) memset(block,0,0x750+0x40);
    if (!block) return 0;
    memcpy(block, tls_init, sizeof(tls_init));
    { /* relocate TLS template pointers (RELR targets at +0x2c,+0x5c) */
      struct { const char* fname; void* fbase; const char* sname; void* saddr; } info;
      extern int dladdr(void*, void*);
      void* ra = __builtin_return_address(0);
      if (dladdr(ra, &info) && info.fbase) {
        unsigned long base = (unsigned long)info.fbase;
        __android_log_print(4,"shim","tls caller base=%lx fname=%s",base,info.fname?info.fname:"?");
        *(unsigned long*)(block+0x2c) += base;
        *(unsigned long*)(block+0x5c) += base;
      }
    }
    pthread_setspecific(tls_key, block);
  }
  unsigned long offset = ti ? ((unsigned long*)ti)[1] : 0x750; /* PA fast bionic TLS slot */
  static int logn; if (logn < 60) { logn++; __android_log_print(4,"shim","tls_get_addr module=%lu offset=0x%lx block=%p",ti ? ((unsigned long*)ti)[0] : 0,offset,block); }
  return block + offset;
}
/* __cxa_thread_atexit_impl */
struct Dtor { void (*fn)(void*); void* arg; struct Dtor* next; };
static pthread_key_t dtor_key;
static pthread_once_t dtor_once = PTHREAD_ONCE_INIT;
static void dtor_run(void* p){
  struct Dtor* d = (struct Dtor*)p;
  while (d){ struct Dtor* n=d->next; d->fn(d->arg); free(d); d=n; }
}
static void dtor_make_key(void){ pthread_key_create(&dtor_key, dtor_run); }
int __cxa_thread_atexit_impl(void (*fn)(void*), void* arg, void* dso){
  (void)dso;
  pthread_once(&dtor_once, dtor_make_key);
  struct Dtor* d = (struct Dtor*)malloc(sizeof(struct Dtor));
  if (!d) return -1;
  d->fn=fn; d->arg=arg; d->next=(struct Dtor*)pthread_getspecific(dtor_key);
  pthread_setspecific(dtor_key, d);
  return 0;
}
char* __gnu_strerror_r(int err, char* buf, size_t len){
  const char* s = strerror(err);
  size_t n = strlen(s); if (n >= len) n = len-1;
  memcpy(buf, s, n); buf[n]=0; return buf;
}
ssize_t getrandom(void* buf, size_t len, unsigned flags){
  (void)flags;
  int fd = open("/dev/urandom", 0);
  if (fd < 0) return -1;
  ssize_t r = read(fd, buf, len); close(fd); return r;
}
extern int fork(void); extern int execve(const char*, char* const[], char* const[]);
extern int dup2(int,int); extern void _exit(int); extern int execvp(const char*, char* const[]);
struct spawn_action { int tag; union {
  struct { int fd; } close_action;
  struct { int fd; int newfd; } dup2_action;
  struct { int fd; const char* path; int oflag; unsigned int mode; } open_action;
} action; };
struct spawn_file_actions { int allocated; int used; struct spawn_action* actions; int pad[16]; };
static int spawn_impl(void* pid, const char* path, const void* fa, char* const argv[], char* const envp[], int use_path){
  int child = fork();
  if (child < 0) return errno;
  if (child == 0){
    const struct spawn_file_actions* f = (const struct spawn_file_actions*)fa;
    if (f && f->actions){
      for (int i = 0; i < f->used; i++){
        const struct spawn_action* a = &f->actions[i];
        if (a->tag == 0){ close(a->action.close_action.fd); }
        else if (a->tag == 1){ dup2(a->action.dup2_action.fd, a->action.dup2_action.newfd); }
        else if (a->tag == 2){
          int fd = open(a->action.open_action.path, a->action.open_action.oflag, a->action.open_action.mode);
          if (fd >= 0){ if (fd != a->action.open_action.fd){ dup2(fd, a->action.open_action.fd); close(fd); } }
        }
      }
    }
    if (use_path && !envp) execvp(path, argv);
    else execve(path, argv, envp);
    _exit(127);
  }
  if (pid) *(int*)pid = child;
  __android_log_print(4,"shim","posix_spawn %s -> pid %d", path, child);
  return 0;
}
int posix_spawn(void* pid, const char* path, const void* fa, const void* attr, char* const argv[], char* const envp[]){
  (void)attr; return spawn_impl(pid, path, fa, argv, envp, 0);
}
int posix_spawnp(void* pid, const char* path, const void* fa, const void* attr, char* const argv[], char* const envp[]){
  (void)attr; return spawn_impl(pid, path, fa, argv, envp, 1);
}
ssize_t process_vm_readv(int pid, const struct iovec* l, unsigned long ln, const struct iovec* r, unsigned long rn, unsigned long flags){
  (void)pid;(void)l;(void)ln;(void)r;(void)rn;(void)flags; errno=38; return -1;
}
int mallopt(int param, int value){ (void)param;(void)value; return 0; }
int posix_madvise(void* addr, size_t len, int advice){ return madvise(addr, len, advice); }
void* funopen64(void* cookie, void* r, void* w, void* s, void* c){ (void)cookie;(void)r;(void)w;(void)s;(void)c; return 0; }
int android_res_nquery(void* a, const char* b, int c, int d){ (void)a;(void)b;(void)c;(void)d; return -1; }
int android_res_nresult(void* a, int* b, unsigned char** c, int* d){ (void)a;(void)b;(void)c;(void)d; return -1; }
void* ASensorManager_getInstanceForPackage(const char* pkg){ (void)pkg; return ASensorManager_getInstance(); }
/* fortify forwards */
void* __memchr_chk(const void* s, int c, size_t n, size_t sl){ (void)sl; return memchr(s,c,n); }
int __poll_chk(void* fds, unsigned long n, int timeout, size_t sl){ (void)sl; extern int poll(void*,unsigned long,int); return poll(fds,n,timeout); }
ssize_t __pread_chk(int fd, void* buf, size_t n, off_t off, size_t sl){ (void)sl; return pread(fd,buf,n,off); }
ssize_t __pread64_chk(int fd, void* buf, size_t n, long long off, size_t sl){ (void)sl; return pread(fd,buf,n,(off_t)off); }
ssize_t __pwrite_chk(int fd, const void* buf, size_t n, off_t off, size_t sl){ (void)sl; return pwrite(fd,buf,n,off); }
ssize_t __pwrite64_chk(int fd, const void* buf, size_t n, long long off, size_t sl){ (void)sl; return pwrite(fd,buf,n,(off_t)off); }
ssize_t __readlink_chk(const char* path, char* buf, size_t n, size_t sl){ (void)sl; return readlink(path,buf,n); }
ssize_t __sendto_chk(int fd, const void* buf, size_t n, int flags, const void* addr, unsigned alen, size_t sl){
  (void)sl; extern ssize_t sendto(int,const void*,size_t,int,const void*,unsigned); return sendto(fd,buf,n,flags,addr,alen);
}
ssize_t __write_chk(int fd, const void* buf, size_t n, size_t sl){ (void)sl; return write(fd,buf,n); }
size_t __fwrite_chk(const void* ptr, size_t size, size_t nmemb, void* stream, size_t sl){
  (void)sl; extern size_t fwrite(const void*,size_t,size_t,void*); return fwrite(ptr,size,nmemb,stream);
}
/* AAudio specials: report unimplemented */
int AAudio_createStreamBuilder(void** out){ if(out)*out=0; return -1000; }
int AAudioStreamBuilder_openStream(void* b, void** out){ (void)b; if(out)*out=0; return -1000; }
const char* AAudio_convertResultToText(int r){ (void)r; return "AAUDIO_ERROR_UNIMPLEMENTED"; }
const char* AAudio_convertStreamStateToText(int s){ (void)s; return "AAUDIO_STREAM_STATE_UNIMPLEMENTED"; }
/* binder status specials */
int AStatus_isOk(const void* s){ (void)s; return 1; }
void* AStatus_newOk(void){ return 0; }
void* AStatus_fromStatus(int s){ (void)s; return 0; }
int AIBinder_isRemote(const void* b){ (void)b; return 0; }

extern void* dlsym(void*, const char*);
static void log_caller(const char* what, int code, void* ra){
  struct { const char* fname; void* fbase; const char* sname; void* saddr; } info;
  extern int dladdr(void*, void*);
  if (dladdr(ra,&info)) __android_log_print(6,"shimexit","%s(%d) from %s +%lx",what,code,info.fname?info.fname:"?",(unsigned long)ra-(unsigned long)info.fbase);
  else __android_log_print(6,"shimexit","%s(%d) from %p",what,code,ra);
}
void exit(int code){ log_caller("exit",code,__builtin_return_address(0)); void (*real)(int)=dlsym((void*)-1,"exit"); if(real) real(code); while(1){} }
void _exit(int code){ log_caller("_exit",code,__builtin_return_address(0)); void (*real)(int)=dlsym((void*)-1,"_exit"); if(real) real(code); while(1){} }
/* ASharedMemory (API26) via ashmem */
extern int ioctl(int, unsigned long, ...);
int ASharedMemory_create(const char* name, size_t size){
  int fd = open("/dev/ashmem", 2); /* O_RDWR */
  if (fd < 0) return -1;
  if (name) { char buf[256]; size_t i=0; for(; i<255 && name[i]; i++) buf[i]=name[i]; buf[i]=0;
    ioctl(fd, 0x41007701UL, buf); }
  if (ioctl(fd, 0x40047703UL, size) < 0) { close(fd); return -1; }
  return fd;
}
int ASharedMemory_setProt(int fd, int prot){
  int r = ioctl(fd, 0x40047705UL, (unsigned long)prot);
  return r < 0 ? 0 : r; /* ashmem cannot always drop write prot; enforcement is advisory */
}
long ASharedMemory_getSize(int fd){
  long r = ioctl(fd, 0x7704UL);
  return r;
}

/* --- GL interposition via eglGetProcAddress --- */
extern void* dlopen(const char*, int);
extern int strcmp(const char*, const char*);
extern int strncmp(const char*, const char*, size_t);
extern char* strncpy(char*, const char*, size_t);
typedef void* (*eglGetProcAddress_t)(const char*);
static eglGetProcAddress_t real_eglGetProcAddress;
static void* resolve_real(const char* name){
  if(!real_eglGetProcAddress){
    void* h = dlopen("libEGL.so", 2);
    if(h) real_eglGetProcAddress = (eglGetProcAddress_t)dlsym(h, "eglGetProcAddress");
  }
  return real_eglGetProcAddress ? real_eglGetProcAddress(name) : 0;
}
static unsigned (*real_glCreateShader)(unsigned);
static void (*real_glShaderSource)(unsigned,int,const char* const*,const int*);
static void (*real_glCompileShader)(unsigned);
static void (*real_glGetShaderiv)(unsigned,unsigned,int*);
static void (*real_glGetShaderInfoLog)(unsigned,int,int*,char*);
static void (*real_glGetIntegerv)(unsigned,int*);
#define MAXSH 256
static struct { unsigned id; unsigned type; char src[8192]; } shaders[MAXSH];
static int nshaders;
static unsigned wrap_glCreateShader(unsigned type){
  if(!real_glCreateShader) real_glCreateShader = resolve_real("glCreateShader");
  unsigned id = real_glCreateShader(type);
  if(nshaders < MAXSH){ shaders[nshaders].id=id; shaders[nshaders].type=type; shaders[nshaders].src[0]=0; nshaders++; }
  return id;
}
static void wrap_glShaderSource(unsigned id,int count,const char* const* strs,const int* lens){
  if(!real_glShaderSource) real_glShaderSource = resolve_real("glShaderSource");
  for(int i=0;i<nshaders;i++) if(shaders[i].id==id){
    size_t off=0;
    for(int j=0;j<count && off<8000;j++){
      const char* s=strs[j]; size_t len = lens&&lens[j]>=0 ? (size_t)lens[j] : strlen(s);
      if(len>8000-off) len=8000-off;
      memcpy(shaders[i].src+off,s,len); off+=len;
    }
    shaders[i].src[off]=0;
  }
  real_glShaderSource(id,count,strs,lens);
}
static void wrap_glCompileShader(unsigned id){
  if(!real_glCompileShader) real_glCompileShader = resolve_real("glCompileShader");
  if(!real_glGetShaderiv) real_glGetShaderiv = resolve_real("glGetShaderiv");
  if(!real_glGetShaderInfoLog) real_glGetShaderInfoLog = resolve_real("glGetShaderInfoLog");
  real_glCompileShader(id);
  int status=1; real_glGetShaderiv(id,0x8B81,&status); /* GL_COMPILE_STATUS */
  if(!status){
    char logbuf[1024]; int ll=0; real_glGetShaderInfoLog(id,1023,&ll,logbuf); logbuf[ll<1023?ll:1023]=0;
    for(int i=0;i<nshaders;i++) if(shaders[i].id==id){
      __android_log_print(6,"shimshader","COMPILE FAIL id=%u type=0x%x log=%s",id,shaders[i].type,logbuf);
      /* log source in 700-char chunks */
      const char* s=shaders[i].src; size_t total=strlen(s);
      for(size_t off=0;off<total;off+=700){
        char chunk[701]; size_t cl=total-off>700?700:total-off;
        memcpy(chunk,s+off,cl); chunk[cl]=0;
        __android_log_print(6,"shimshader","SRC[%u] %s",(unsigned)off,chunk);
      }
    }
  }
}
static void wrap_glGetIntegerv(unsigned pname,int* params){
  if(!real_glGetIntegerv) real_glGetIntegerv = resolve_real("glGetIntegerv");
  real_glGetIntegerv(pname,params);
  int orig=params?*params:-999;
  if(params){
    if(pname==0x8B4A) *params=512;       /* MAX_VERTEX_UNIFORM_COMPONENTS */
    else if(pname==0x8B49) *params=512;  /* MAX_FRAGMENT_UNIFORM_COMPONENTS */
    else if(pname==0x8B4C) *params=32;   /* MAX_VARYING_COMPONENTS */
    else if(pname==0x8B4B) *params=4;    /* MAX_VERTEX_TEXTURE_IMAGE_UNITS */
    else if(pname==0x8DFC) *params=32;   /* MAX_VARYING_VECTORS-ish */
  }
}

static int stub_eglQueryDeviceAttribEXT(void* dpy,int attrib,long long* value){ (void)dpy;(void)attrib; if(value)*value=0; return 0; }
static void stub_glGetInteger64vEXT(unsigned pname,long long* params){
  if(!real_glGetIntegerv) real_glGetIntegerv = resolve_real("glGetIntegerv");
  int v=0; if(real_glGetIntegerv) real_glGetIntegerv(pname,&v);
  if(params)*params=v;
}
static const unsigned char* (*real_glGetString)(unsigned);
static const unsigned char* wrap_glGetString(unsigned name){
  if(!real_glGetString) real_glGetString = resolve_real("glGetString");
  const unsigned char* r = real_glGetString ? real_glGetString(name) : 0;
  return r;
}
void* eglGetProcAddress(const char* name){
  if(name){
    if(!strcmp(name,"glGetString")) return (void*)wrap_glGetString;
    if(!strcmp(name,"glCreateShader")) return (void*)wrap_glCreateShader;
    if(!strcmp(name,"glShaderSource")) return (void*)wrap_glShaderSource;
    if(!strcmp(name,"glCompileShader")) return (void*)wrap_glCompileShader;
    if(!strcmp(name,"glGetIntegerv")) return (void*)wrap_glGetIntegerv;
    if(!strcmp(name,"eglQueryDeviceAttribEXT")){ void* r=resolve_real(name); return r?r:(void*)stub_eglQueryDeviceAttribEXT; }
    if(!strcmp(name,"glGetInteger64vEXT")){ void* r=resolve_real(name); return r?r:(void*)stub_glGetInteger64vEXT; }
    if(!strncmp(name,"eglQueryDevice",14)||!strncmp(name,"eglQueryDisplayAttrib",21)){ void* r=resolve_real(name); return r?r:(void*)stub_eglQueryDeviceAttribEXT; }
  }
  void* r = resolve_real(name);
  if(!r) __android_log_print(6,"shimgl","NULL proc %s", name?name:"(null)");
  return r;
}
void* eglGetProcAddresX(const char* name){ return eglGetProcAddress(name); }
void* dlsyX(void* handle, const char* name){
  if(name && !strcmp(name,"eglGetProcAddress")){
    return (void*)eglGetProcAddress;
  }
  return dlsym(handle, name);
}
int android_get_device_api_level(void){ return 29; }
