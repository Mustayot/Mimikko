.class Ldef/ape$b;
.super Ljava/lang/Object;
.source "FileDownloadSerialQueue.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic bBQ:Ldef/ape;


# direct methods
.method private constructor <init>(Ldef/ape;)V
    .locals 0

    .line 169
    iput-object p1, p0, Ldef/ape$b;->bBQ:Ldef/ape;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/ape;Ldef/ape$1;)V
    .locals 0

    .line 169
    invoke-direct {p0, p1}, Ldef/ape$b;-><init>(Ldef/ape;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 173
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 176
    :cond_0
    :try_start_0
    iget-object p1, p0, Ldef/ape$b;->bBQ:Ldef/ape;

    iget-boolean p1, p1, Ldef/ape;->paused:Z

    if-eqz p1, :cond_1

    goto :goto_0

    .line 177
    :cond_1
    iget-object p1, p0, Ldef/ape$b;->bBQ:Ldef/ape;

    iget-object v0, p0, Ldef/ape$b;->bBQ:Ldef/ape;

    invoke-static {v0}, Ldef/ape;->a(Ldef/ape;)Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/amm;

    iput-object v0, p1, Ldef/ape;->bBN:Ldef/amm;

    .line 178
    iget-object p1, p0, Ldef/ape$b;->bBQ:Ldef/ape;

    iget-object p1, p1, Ldef/ape;->bBN:Ldef/amm;

    iget-object v0, p0, Ldef/ape$b;->bBQ:Ldef/ape;

    iget-object v0, v0, Ldef/ape;->bBO:Ldef/ape$a;

    invoke-interface {p1, v0}, Ldef/amm;->b(Ldef/amm$a;)Ldef/amm;

    move-result-object p1

    .line 179
    invoke-interface {p1}, Ldef/amm;->start()I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
