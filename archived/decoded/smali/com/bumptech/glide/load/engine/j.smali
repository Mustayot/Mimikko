.class Lcom/bumptech/glide/load/engine/j;
.super Ljava/lang/Object;
.source "EngineJob.java"

# interfaces
.implements Lcom/bumptech/glide/load/engine/DecodeJob$a;
.implements Ldef/sb$c;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bumptech/glide/load/engine/j$b;,
        Lcom/bumptech/glide/load/engine/j$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/bumptech/glide/load/engine/DecodeJob$a<",
        "TR;>;",
        "Ldef/sb$c;"
    }
.end annotation


# static fields
.field private static final aAg:Lcom/bumptech/glide/load/engine/j$a;

.field private static final aAh:Landroid/os/Handler;

.field private static final aAi:I = 0x1

.field private static final aAj:I = 0x2

.field private static final aAk:I = 0x3


# instance fields
.field private final aAa:Lcom/bumptech/glide/load/engine/k;

.field private final aAl:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bumptech/glide/request/h;",
            ">;"
        }
    .end annotation
.end field

.field private final aAm:Lcom/bumptech/glide/load/engine/j$a;

.field private aAn:Z

.field private aAo:Z

.field private aAp:Z

.field private aAq:Lcom/bumptech/glide/load/engine/o;

.field private aAr:Z

.field private aAs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bumptech/glide/request/h;",
            ">;"
        }
    .end annotation
.end field

.field private aAt:Lcom/bumptech/glide/load/engine/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/load/engine/n<",
            "*>;"
        }
    .end annotation
.end field

.field private aAu:Lcom/bumptech/glide/load/engine/DecodeJob;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/load/engine/DecodeJob<",
            "TR;>;"
        }
    .end annotation
.end field

.field private final auA:Ldef/nk;

.field private final auG:Ldef/nk;

.field private final auz:Ldef/nk;

.field private ayB:Z

.field private ayC:Lcom/bumptech/glide/load/engine/t;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/load/engine/t<",
            "*>;"
        }
    .end annotation
.end field

.field private final azZ:Ldef/nk;

.field private final azb:Ldef/sd;

.field private final azc:Landroid/support/v4/util/Pools$Pool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/Pools$Pool<",
            "Lcom/bumptech/glide/load/engine/j<",
            "*>;>;"
        }
    .end annotation
.end field

.field private azk:Z

.field private dataSource:Lcom/bumptech/glide/load/DataSource;

.field private volatile isCancelled:Z

.field private key:Lcom/bumptech/glide/load/d;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 26
    new-instance v0, Lcom/bumptech/glide/load/engine/j$a;

    invoke-direct {v0}, Lcom/bumptech/glide/load/engine/j$a;-><init>()V

    sput-object v0, Lcom/bumptech/glide/load/engine/j;->aAg:Lcom/bumptech/glide/load/engine/j$a;

    .line 27
    new-instance v0, Landroid/os/Handler;

    .line 28
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lcom/bumptech/glide/load/engine/j$b;

    invoke-direct {v2}, Lcom/bumptech/glide/load/engine/j$b;-><init>()V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    sput-object v0, Lcom/bumptech/glide/load/engine/j;->aAh:Landroid/os/Handler;

    return-void
.end method

.method constructor <init>(Ldef/nk;Ldef/nk;Ldef/nk;Ldef/nk;Lcom/bumptech/glide/load/engine/k;Landroid/support/v4/util/Pools$Pool;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/nk;",
            "Ldef/nk;",
            "Ldef/nk;",
            "Ldef/nk;",
            "Lcom/bumptech/glide/load/engine/k;",
            "Landroid/support/v4/util/Pools$Pool<",
            "Lcom/bumptech/glide/load/engine/j<",
            "*>;>;)V"
        }
    .end annotation

    .line 72
    sget-object v7, Lcom/bumptech/glide/load/engine/j;->aAg:Lcom/bumptech/glide/load/engine/j$a;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/bumptech/glide/load/engine/j;-><init>(Ldef/nk;Ldef/nk;Ldef/nk;Ldef/nk;Lcom/bumptech/glide/load/engine/k;Landroid/support/v4/util/Pools$Pool;Lcom/bumptech/glide/load/engine/j$a;)V

    return-void
.end method

.method constructor <init>(Ldef/nk;Ldef/nk;Ldef/nk;Ldef/nk;Lcom/bumptech/glide/load/engine/k;Landroid/support/v4/util/Pools$Pool;Lcom/bumptech/glide/load/engine/j$a;)V
    .locals 2
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/nk;",
            "Ldef/nk;",
            "Ldef/nk;",
            "Ldef/nk;",
            "Lcom/bumptech/glide/load/engine/k;",
            "Landroid/support/v4/util/Pools$Pool<",
            "Lcom/bumptech/glide/load/engine/j<",
            "*>;>;",
            "Lcom/bumptech/glide/load/engine/j$a;",
            ")V"
        }
    .end annotation

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAl:Ljava/util/List;

    .line 37
    invoke-static {}, Ldef/sd;->BM()Ldef/sd;

    move-result-object v0

    iput-object v0, p0, Lcom/bumptech/glide/load/engine/j;->azb:Ldef/sd;

    .line 91
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/j;->auA:Ldef/nk;

    .line 92
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/j;->auz:Ldef/nk;

    .line 93
    iput-object p3, p0, Lcom/bumptech/glide/load/engine/j;->azZ:Ldef/nk;

    .line 94
    iput-object p4, p0, Lcom/bumptech/glide/load/engine/j;->auG:Ldef/nk;

    .line 95
    iput-object p5, p0, Lcom/bumptech/glide/load/engine/j;->aAa:Lcom/bumptech/glide/load/engine/k;

    .line 96
    iput-object p6, p0, Lcom/bumptech/glide/load/engine/j;->azc:Landroid/support/v4/util/Pools$Pool;

    .line 97
    iput-object p7, p0, Lcom/bumptech/glide/load/engine/j;->aAm:Lcom/bumptech/glide/load/engine/j$a;

    return-void
.end method

.method private be(Z)V
    .locals 2

    .line 238
    invoke-static {}, Ldef/rz;->BF()V

    .line 239
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAl:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 240
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/j;->key:Lcom/bumptech/glide/load/d;

    .line 241
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAt:Lcom/bumptech/glide/load/engine/n;

    .line 242
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/j;->ayC:Lcom/bumptech/glide/load/engine/t;

    .line 243
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/j;->aAs:Ljava/util/List;

    if-eqz v1, :cond_0

    .line 244
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/j;->aAs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    :cond_0
    const/4 v1, 0x0

    .line 246
    iput-boolean v1, p0, Lcom/bumptech/glide/load/engine/j;->aAr:Z

    .line 247
    iput-boolean v1, p0, Lcom/bumptech/glide/load/engine/j;->isCancelled:Z

    .line 248
    iput-boolean v1, p0, Lcom/bumptech/glide/load/engine/j;->aAp:Z

    .line 249
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/j;->aAu:Lcom/bumptech/glide/load/engine/DecodeJob;

    invoke-virtual {v1, p1}, Lcom/bumptech/glide/load/engine/DecodeJob;->be(Z)V

    .line 250
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAu:Lcom/bumptech/glide/load/engine/DecodeJob;

    .line 251
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAq:Lcom/bumptech/glide/load/engine/o;

    .line 252
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/j;->dataSource:Lcom/bumptech/glide/load/DataSource;

    .line 253
    iget-object p1, p0, Lcom/bumptech/glide/load/engine/j;->azc:Landroid/support/v4/util/Pools$Pool;

    invoke-interface {p1, p0}, Landroid/support/v4/util/Pools$Pool;->release(Ljava/lang/Object;)Z

    return-void
.end method

.method private c(Lcom/bumptech/glide/request/h;)V
    .locals 2

    .line 163
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAs:Ljava/util/List;

    if-nez v0, :cond_0

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAs:Ljava/util/List;

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 167
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method private d(Lcom/bumptech/glide/request/h;)Z
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAs:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private xP()Ldef/nk;
    .locals 1

    .line 153
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAn:Z

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->azZ:Ldef/nk;

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAo:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->auG:Ldef/nk;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->auz:Ldef/nk;

    :goto_0
    return-object v0
.end method


# virtual methods
.method public a(Lcom/bumptech/glide/load/engine/o;)V
    .locals 1

    .line 265
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/j;->aAq:Lcom/bumptech/glide/load/engine/o;

    .line 266
    sget-object p1, Lcom/bumptech/glide/load/engine/j;->aAh:Landroid/os/Handler;

    const/4 v0, 0x2

    invoke-virtual {p1, v0, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method a(Lcom/bumptech/glide/request/h;)V
    .locals 2

    .line 124
    invoke-static {}, Ldef/rz;->BF()V

    .line 125
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->azb:Ldef/sd;

    invoke-virtual {v0}, Ldef/sd;->BN()V

    .line 126
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAp:Z

    if-eqz v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAt:Lcom/bumptech/glide/load/engine/n;

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/j;->dataSource:Lcom/bumptech/glide/load/DataSource;

    invoke-interface {p1, v0, v1}, Lcom/bumptech/glide/request/h;->c(Lcom/bumptech/glide/load/engine/t;Lcom/bumptech/glide/load/DataSource;)V

    goto :goto_0

    .line 128
    :cond_0
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAr:Z

    if-eqz v0, :cond_1

    .line 129
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAq:Lcom/bumptech/glide/load/engine/o;

    invoke-interface {p1, v0}, Lcom/bumptech/glide/request/h;->a(Lcom/bumptech/glide/load/engine/o;)V

    goto :goto_0

    .line 131
    :cond_1
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAl:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method b(Lcom/bumptech/glide/load/d;ZZZZ)Lcom/bumptech/glide/load/engine/j;
    .locals 0
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/d;",
            "ZZZZ)",
            "Lcom/bumptech/glide/load/engine/j<",
            "TR;>;"
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/j;->key:Lcom/bumptech/glide/load/d;

    .line 108
    iput-boolean p2, p0, Lcom/bumptech/glide/load/engine/j;->ayB:Z

    .line 109
    iput-boolean p3, p0, Lcom/bumptech/glide/load/engine/j;->aAn:Z

    .line 110
    iput-boolean p4, p0, Lcom/bumptech/glide/load/engine/j;->aAo:Z

    .line 111
    iput-boolean p5, p0, Lcom/bumptech/glide/load/engine/j;->azk:Z

    return-object p0
.end method

.method public b(Lcom/bumptech/glide/load/engine/DecodeJob;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/engine/DecodeJob<",
            "*>;)V"
        }
    .end annotation

    .line 273
    invoke-direct {p0}, Lcom/bumptech/glide/load/engine/j;->xP()Ldef/nk;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/nk;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method b(Lcom/bumptech/glide/request/h;)V
    .locals 1

    .line 136
    invoke-static {}, Ldef/rz;->BF()V

    .line 137
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->azb:Ldef/sd;

    invoke-virtual {v0}, Ldef/sd;->BN()V

    .line 138
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAp:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAr:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAl:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 142
    iget-object p1, p0, Lcom/bumptech/glide/load/engine/j;->aAl:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 143
    invoke-virtual {p0}, Lcom/bumptech/glide/load/engine/j;->cancel()V

    goto :goto_1

    .line 139
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lcom/bumptech/glide/load/engine/j;->c(Lcom/bumptech/glide/request/h;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public c(Lcom/bumptech/glide/load/engine/DecodeJob;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/engine/DecodeJob<",
            "TR;>;)V"
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/j;->aAu:Lcom/bumptech/glide/load/engine/DecodeJob;

    .line 117
    invoke-virtual {p1}, Lcom/bumptech/glide/load/engine/DecodeJob;->xu()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 118
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->auA:Ldef/nk;

    goto :goto_0

    .line 119
    :cond_0
    invoke-direct {p0}, Lcom/bumptech/glide/load/engine/j;->xP()Ldef/nk;

    move-result-object v0

    .line 120
    :goto_0
    invoke-virtual {v0, p1}, Ldef/nk;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public c(Lcom/bumptech/glide/load/engine/t;Lcom/bumptech/glide/load/DataSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/engine/t<",
            "TR;>;",
            "Lcom/bumptech/glide/load/DataSource;",
            ")V"
        }
    .end annotation

    .line 258
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/j;->ayC:Lcom/bumptech/glide/load/engine/t;

    .line 259
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/j;->dataSource:Lcom/bumptech/glide/load/DataSource;

    .line 260
    sget-object p1, Lcom/bumptech/glide/load/engine/j;->aAh:Landroid/os/Handler;

    const/4 p2, 0x1

    invoke-virtual {p1, p2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method cancel()V
    .locals 2

    .line 177
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAr:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAp:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->isCancelled:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 181
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->isCancelled:Z

    .line 182
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAu:Lcom/bumptech/glide/load/engine/DecodeJob;

    invoke-virtual {v0}, Lcom/bumptech/glide/load/engine/DecodeJob;->cancel()V

    .line 185
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAa:Lcom/bumptech/glide/load/engine/k;

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/j;->key:Lcom/bumptech/glide/load/d;

    invoke-interface {v0, p0, v1}, Lcom/bumptech/glide/load/engine/k;->a(Lcom/bumptech/glide/load/engine/j;Lcom/bumptech/glide/load/d;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method isCancelled()Z
    .locals 1

    .line 190
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->isCancelled:Z

    return v0
.end method

.method public xE()Ldef/sd;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 303
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->azb:Ldef/sd;

    return-object v0
.end method

.method xO()Z
    .locals 1

    .line 149
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->azk:Z

    return v0
.end method

.method xQ()V
    .locals 6

    .line 195
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->azb:Ldef/sd;

    invoke-virtual {v0}, Ldef/sd;->BN()V

    .line 196
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->isCancelled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 197
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->ayC:Lcom/bumptech/glide/load/engine/t;

    invoke-interface {v0}, Lcom/bumptech/glide/load/engine/t;->recycle()V

    .line 198
    invoke-direct {p0, v1}, Lcom/bumptech/glide/load/engine/j;->be(Z)V

    return-void

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAl:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 202
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAp:Z

    if-nez v0, :cond_3

    .line 205
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAm:Lcom/bumptech/glide/load/engine/j$a;

    iget-object v2, p0, Lcom/bumptech/glide/load/engine/j;->ayC:Lcom/bumptech/glide/load/engine/t;

    iget-boolean v3, p0, Lcom/bumptech/glide/load/engine/j;->ayB:Z

    invoke-virtual {v0, v2, v3}, Lcom/bumptech/glide/load/engine/j$a;->a(Lcom/bumptech/glide/load/engine/t;Z)Lcom/bumptech/glide/load/engine/n;

    move-result-object v0

    iput-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAt:Lcom/bumptech/glide/load/engine/n;

    const/4 v0, 0x1

    .line 206
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAp:Z

    .line 210
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAt:Lcom/bumptech/glide/load/engine/n;

    invoke-virtual {v0}, Lcom/bumptech/glide/load/engine/n;->acquire()V

    .line 211
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAa:Lcom/bumptech/glide/load/engine/k;

    iget-object v2, p0, Lcom/bumptech/glide/load/engine/j;->key:Lcom/bumptech/glide/load/d;

    iget-object v3, p0, Lcom/bumptech/glide/load/engine/j;->aAt:Lcom/bumptech/glide/load/engine/n;

    invoke-interface {v0, p0, v2, v3}, Lcom/bumptech/glide/load/engine/k;->a(Lcom/bumptech/glide/load/engine/j;Lcom/bumptech/glide/load/d;Lcom/bumptech/glide/load/engine/n;)V

    .line 214
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAl:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 215
    iget-object v3, p0, Lcom/bumptech/glide/load/engine/j;->aAl:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bumptech/glide/request/h;

    .line 216
    invoke-direct {p0, v3}, Lcom/bumptech/glide/load/engine/j;->d(Lcom/bumptech/glide/request/h;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 217
    iget-object v4, p0, Lcom/bumptech/glide/load/engine/j;->aAt:Lcom/bumptech/glide/load/engine/n;

    invoke-virtual {v4}, Lcom/bumptech/glide/load/engine/n;->acquire()V

    .line 218
    iget-object v4, p0, Lcom/bumptech/glide/load/engine/j;->aAt:Lcom/bumptech/glide/load/engine/n;

    iget-object v5, p0, Lcom/bumptech/glide/load/engine/j;->dataSource:Lcom/bumptech/glide/load/DataSource;

    invoke-interface {v3, v4, v5}, Lcom/bumptech/glide/request/h;->c(Lcom/bumptech/glide/load/engine/t;Lcom/bumptech/glide/load/DataSource;)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 222
    :cond_2
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAt:Lcom/bumptech/glide/load/engine/n;

    invoke-virtual {v0}, Lcom/bumptech/glide/load/engine/n;->release()V

    .line 224
    invoke-direct {p0, v1}, Lcom/bumptech/glide/load/engine/j;->be(Z)V

    return-void

    .line 203
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already have resource"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 201
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Received a resource without any callbacks to notify"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method xR()V
    .locals 2

    .line 229
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->azb:Ldef/sd;

    invoke-virtual {v0}, Ldef/sd;->BN()V

    .line 230
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->isCancelled:Z

    if-eqz v0, :cond_0

    .line 233
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAa:Lcom/bumptech/glide/load/engine/k;

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/j;->key:Lcom/bumptech/glide/load/d;

    invoke-interface {v0, p0, v1}, Lcom/bumptech/glide/load/engine/k;->a(Lcom/bumptech/glide/load/engine/j;Lcom/bumptech/glide/load/d;)V

    const/4 v0, 0x0

    .line 234
    invoke-direct {p0, v0}, Lcom/bumptech/glide/load/engine/j;->be(Z)V

    return-void

    .line 231
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Not cancelled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method xS()V
    .locals 4

    .line 278
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->azb:Ldef/sd;

    invoke-virtual {v0}, Ldef/sd;->BN()V

    .line 279
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->isCancelled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 280
    invoke-direct {p0, v1}, Lcom/bumptech/glide/load/engine/j;->be(Z)V

    return-void

    .line 282
    :cond_0
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAl:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 284
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAr:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    .line 287
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/j;->aAr:Z

    .line 289
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAa:Lcom/bumptech/glide/load/engine/k;

    iget-object v2, p0, Lcom/bumptech/glide/load/engine/j;->key:Lcom/bumptech/glide/load/d;

    const/4 v3, 0x0

    invoke-interface {v0, p0, v2, v3}, Lcom/bumptech/glide/load/engine/k;->a(Lcom/bumptech/glide/load/engine/j;Lcom/bumptech/glide/load/d;Lcom/bumptech/glide/load/engine/n;)V

    .line 291
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/j;->aAl:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bumptech/glide/request/h;

    .line 292
    invoke-direct {p0, v2}, Lcom/bumptech/glide/load/engine/j;->d(Lcom/bumptech/glide/request/h;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 293
    iget-object v3, p0, Lcom/bumptech/glide/load/engine/j;->aAq:Lcom/bumptech/glide/load/engine/o;

    invoke-interface {v2, v3}, Lcom/bumptech/glide/request/h;->a(Lcom/bumptech/glide/load/engine/o;)V

    goto :goto_0

    .line 297
    :cond_2
    invoke-direct {p0, v1}, Lcom/bumptech/glide/load/engine/j;->be(Z)V

    return-void

    .line 285
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already failed once"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 283
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Received an exception without any callbacks to notify"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
