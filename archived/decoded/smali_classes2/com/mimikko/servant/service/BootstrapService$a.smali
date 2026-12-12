.class public Lcom/mimikko/servant/service/BootstrapService$a;
.super Landroid/os/Binder;
.source "BootstrapService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/service/BootstrapService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic diD:Lcom/mimikko/servant/service/BootstrapService;


# direct methods
.method public constructor <init>(Lcom/mimikko/servant/service/BootstrapService;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/mimikko/servant/service/BootstrapService$a;->diD:Lcom/mimikko/servant/service/BootstrapService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public af(Ljava/lang/Class;)Lcom/mimikko/servant/service/a;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/servant/service/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/mimikko/servant/service/BootstrapService$a;->diD:Lcom/mimikko/servant/service/BootstrapService;

    invoke-static {v0}, Lcom/mimikko/servant/service/BootstrapService;->a(Lcom/mimikko/servant/service/BootstrapService;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/service/a;

    .line 61
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
