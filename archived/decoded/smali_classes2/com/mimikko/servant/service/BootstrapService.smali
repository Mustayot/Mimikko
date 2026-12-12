.class public Lcom/mimikko/servant/service/BootstrapService;
.super Landroid/app/Service;
.source "BootstrapService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/service/BootstrapService$a;
    }
.end annotation


# instance fields
.field private diB:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/mimikko/servant/service/a;",
            ">;"
        }
    .end annotation
.end field

.field private diC:Lcom/mimikko/servant/service/BootstrapService$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 16
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/service/BootstrapService;->diB:Ljava/util/concurrent/ConcurrentHashMap;

    .line 17
    new-instance v0, Lcom/mimikko/servant/service/BootstrapService$a;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/service/BootstrapService$a;-><init>(Lcom/mimikko/servant/service/BootstrapService;)V

    iput-object v0, p0, Lcom/mimikko/servant/service/BootstrapService;->diC:Lcom/mimikko/servant/service/BootstrapService$a;

    .line 20
    new-instance v0, Ldef/ble;

    invoke-direct {v0, p0}, Ldef/ble;-><init>(Lcom/mimikko/servant/service/BootstrapService;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/service/BootstrapService;->a(Lcom/mimikko/servant/service/a;)V

    .line 21
    new-instance v0, Lcom/mimikko/servant/service/filesystem/FileManagerService;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;-><init>(Lcom/mimikko/servant/service/BootstrapService;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/service/BootstrapService;->a(Lcom/mimikko/servant/service/a;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/service/BootstrapService;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/mimikko/servant/service/BootstrapService;->diB:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method private static synthetic b(Ljava/util/Map$Entry;)V
    .locals 0

    .line 47
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/servant/service/a;

    invoke-virtual {p0}, Lcom/mimikko/servant/service/a;->onDestroy()V

    return-void
.end method

.method private static synthetic c(Ljava/util/Map$Entry;)V
    .locals 0

    .line 31
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/servant/service/a;

    invoke-virtual {p0}, Lcom/mimikko/servant/service/a;->onCreate()V

    return-void
.end method

.method public static synthetic lambda$A1REeelD2r3cL9vH-BWJq44ZXR0(Ljava/util/Map$Entry;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/service/BootstrapService;->c(Ljava/util/Map$Entry;)V

    return-void
.end method

.method public static synthetic lambda$UAlL5tWpY8q8abtFY4KJkRdzUWY(Ljava/util/Map$Entry;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/service/BootstrapService;->b(Ljava/util/Map$Entry;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/service/a;)V
    .locals 2

    .line 25
    iget-object v0, p0, Lcom/mimikko/servant/service/BootstrapService;->diB:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/mimikko/servant/service/a;->ayt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 54
    iget-object p1, p0, Lcom/mimikko/servant/service/BootstrapService;->diC:Lcom/mimikko/servant/service/BootstrapService$a;

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 30
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 31
    iget-object v0, p0, Lcom/mimikko/servant/service/BootstrapService;->diB:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ldef/ib;->i(Ljava/util/Map;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/service/-$$Lambda$BootstrapService$A1REeelD2r3cL9vH-BWJq44ZXR0;->INSTANCE:Lcom/mimikko/servant/service/-$$Lambda$BootstrapService$A1REeelD2r3cL9vH-BWJq44ZXR0;

    invoke-virtual {v0, v1}, Ldef/ib;->f(Ldef/ij;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/mimikko/servant/service/BootstrapService;->diB:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ldef/ib;->i(Ljava/util/Map;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/service/-$$Lambda$BootstrapService$UAlL5tWpY8q8abtFY4KJkRdzUWY;->INSTANCE:Lcom/mimikko/servant/service/-$$Lambda$BootstrapService$UAlL5tWpY8q8abtFY4KJkRdzUWY;

    invoke-virtual {v0, v1}, Ldef/ib;->f(Ldef/ij;)V

    .line 48
    iget-object v0, p0, Lcom/mimikko/servant/service/BootstrapService;->diB:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 49
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    if-nez p1, :cond_0

    .line 36
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1

    .line 37
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string p3, "command"

    .line 38
    invoke-virtual {p1, p3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 39
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/servant/service/BootstrapService;->diB:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 40
    iget-object v0, p0, Lcom/mimikko/servant/service/BootstrapService;->diB:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/servant/service/a;

    invoke-virtual {p2, p3, p1}, Lcom/mimikko/servant/service/a;->b(Ljava/lang/String;Landroid/content/Intent;)V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method
