.class public Ldef/aoa;
.super Ljava/lang/Object;
.source "RemitDatabase.java"

# interfaces
.implements Ldef/any;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aoa$a;
    }
.end annotation


# static fields
.field private static final bxr:I


# instance fields
.field private final bxl:Ldef/anz;

.field private final bxm:Ldef/aob;

.field private final bxn:J

.field private final bxo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private bxp:Ljava/util/concurrent/atomic/AtomicInteger;

.field private volatile bxq:Ljava/lang/Thread;

.field private handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/aoa;->bxo:Ljava/util/List;

    .line 49
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Ldef/aoa;->bxp:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 55
    new-instance v0, Ldef/anz;

    invoke-direct {v0}, Ldef/anz;-><init>()V

    iput-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    .line 56
    new-instance v0, Ldef/aob;

    invoke-direct {v0}, Ldef/aob;-><init>()V

    iput-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    .line 57
    invoke-static {}, Ldef/apd;->Vw()Ldef/apd;

    move-result-object v0

    iget-wide v0, v0, Ldef/apd;->bBy:J

    iput-wide v0, p0, Ldef/aoa;->bxn:J

    .line 59
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "RemitHandoverToDB"

    .line 60
    invoke-static {v1}, Ldef/apf;->dX(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 61
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 62
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v2, Ldef/aoa$1;

    invoke-direct {v2, p0}, Ldef/aoa$1;-><init>(Ldef/aoa;)V

    invoke-direct {v1, v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Ldef/aoa;->handler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic a(Ldef/aoa;)Ljava/lang/Thread;
    .locals 0

    .line 39
    iget-object p0, p0, Ldef/aoa;->bxq:Ljava/lang/Thread;

    return-object p0
.end method

.method static synthetic a(Ldef/aoa;Ljava/lang/Thread;)Ljava/lang/Thread;
    .locals 0

    .line 39
    iput-object p1, p0, Ldef/aoa;->bxq:Ljava/lang/Thread;

    return-object p1
.end method

.method static synthetic a(Ldef/aoa;I)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Ldef/aoa;->it(I)V

    return-void
.end method

.method static synthetic b(Ldef/aoa;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 39
    iget-object p0, p0, Ldef/aoa;->bxp:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static synthetic c(Ldef/aoa;)Ljava/util/List;
    .locals 0

    .line 39
    iget-object p0, p0, Ldef/aoa;->bxo:Ljava/util/List;

    return-object p0
.end method

.method private it(I)V
    .locals 4

    .line 92
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_0

    const-string v0, "sync cache to db %d"

    const/4 v1, 0x1

    .line 93
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {p0, v0, v1}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 100
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    iget-object v1, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v1, p1}, Ldef/anz;->ip(I)Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aob;->c(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V

    .line 101
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1}, Ldef/anz;->iq(I)Ljava/util/List;

    move-result-object v0

    .line 102
    iget-object v1, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v1, p1}, Ldef/aob;->ir(I)V

    .line 103
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/liulishuo/filedownloader/model/a;

    .line 104
    iget-object v1, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v1, v0}, Ldef/aob;->a(Lcom/liulishuo/filedownloader/model/a;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private iu(I)Z
    .locals 1

    .line 109
    iget-object v0, p0, Ldef/aoa;->bxo:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private iv(I)V
    .locals 1

    .line 206
    iget-object v0, p0, Ldef/aoa;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 207
    iget-object v0, p0, Ldef/aoa;->bxp:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ne v0, p1, :cond_0

    .line 208
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iput-object p1, p0, Ldef/aoa;->bxq:Ljava/lang/Thread;

    .line 209
    iget-object p1, p0, Ldef/aoa;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 210
    invoke-static {}, Ljava/util/concurrent/locks/LockSupport;->park()V

    goto :goto_0

    .line 212
    :cond_0
    invoke-direct {p0, p1}, Ldef/aoa;->it(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public TB()Ldef/any$a;
    .locals 3

    .line 252
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    iget-object v1, p0, Ldef/aoa;->bxl:Ldef/anz;

    iget-object v1, v1, Ldef/anz;->bxi:Landroid/util/SparseArray;

    iget-object v2, p0, Ldef/aoa;->bxl:Ldef/anz;

    iget-object v2, v2, Ldef/anz;->bxj:Landroid/util/SparseArray;

    invoke-virtual {v0, v1, v2}, Ldef/aob;->a(Landroid/util/SparseArray;Landroid/util/SparseArray;)Ldef/any$a;

    move-result-object v0

    return-object v0
.end method

.method public a(IIJ)V
    .locals 1

    .line 139
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldef/anz;->a(IIJ)V

    .line 141
    invoke-direct {p0, p1}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 142
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldef/aob;->a(IIJ)V

    return-void
.end method

.method public a(IJLjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 188
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    move v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Ldef/anz;->a(IJLjava/lang/String;Ljava/lang/String;)V

    .line 189
    invoke-direct {p0, p1}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 190
    :cond_0
    iget-object v1, p0, Ldef/aoa;->bxm:Ldef/aob;

    move v2, p1

    move-wide v3, p2

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Ldef/aob;->a(IJLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(ILjava/lang/String;JJI)V
    .locals 10

    move-object v0, p0

    .line 182
    iget-object v1, v0, Ldef/aoa;->bxl:Ldef/anz;

    move v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-wide v6, p5

    move/from16 v8, p7

    invoke-virtual/range {v1 .. v8}, Ldef/anz;->a(ILjava/lang/String;JJI)V

    .line 183
    invoke-direct {p0, p1}, Ldef/aoa;->iu(I)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 184
    :cond_0
    iget-object v2, v0, Ldef/aoa;->bxm:Ldef/aob;

    move v3, p1

    move-object v4, p2

    move-wide v5, p3

    move-wide v7, p5

    move/from16 v9, p7

    invoke-virtual/range {v2 .. v9}, Ldef/aob;->a(ILjava/lang/String;JJI)V

    return-void
.end method

.method public a(ILjava/lang/Throwable;J)V
    .locals 1

    .line 217
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldef/anz;->a(ILjava/lang/Throwable;J)V

    .line 218
    invoke-direct {p0, p1}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 219
    invoke-direct {p0, p1}, Ldef/aoa;->iv(I)V

    .line 221
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldef/aob;->a(ILjava/lang/Throwable;J)V

    .line 222
    iget-object p2, p0, Ldef/aoa;->bxo:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/liulishuo/filedownloader/model/a;)V
    .locals 1

    .line 132
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1}, Ldef/anz;->a(Lcom/liulishuo/filedownloader/model/a;)V

    .line 133
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/model/a;->getId()I

    move-result v0

    .line 134
    invoke-direct {p0, v0}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 135
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1}, Ldef/aob;->a(Lcom/liulishuo/filedownloader/model/a;)V

    return-void
.end method

.method public b(ILjava/lang/Throwable;)V
    .locals 1

    .line 200
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1, p2}, Ldef/anz;->b(ILjava/lang/Throwable;)V

    .line 201
    invoke-direct {p0, p1}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 202
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1, p2}, Ldef/aob;->b(ILjava/lang/Throwable;)V

    return-void
.end method

.method public b(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V
    .locals 1

    .line 159
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1}, Ldef/anz;->b(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V

    .line 160
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 161
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1}, Ldef/aob;->b(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V

    return-void
.end method

.method public bc(II)V
    .locals 1

    .line 152
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1, p2}, Ldef/anz;->bc(II)V

    .line 153
    invoke-direct {p0, p1}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 154
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1, p2}, Ldef/aob;->bc(II)V

    return-void
.end method

.method public c(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V
    .locals 1

    .line 165
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1}, Ldef/anz;->c(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V

    .line 166
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 167
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1}, Ldef/aob;->c(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V

    return-void
.end method

.method public clear()V
    .locals 1

    .line 176
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0}, Ldef/anz;->clear()V

    .line 177
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0}, Ldef/aob;->clear()V

    return-void
.end method

.method public io(I)V
    .locals 3

    .line 113
    iget-object v0, p0, Ldef/aoa;->handler:Landroid/os/Handler;

    iget-wide v1, p0, Ldef/aoa;->bxn:J

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public ip(I)Lcom/liulishuo/filedownloader/model/FileDownloadModel;
    .locals 1

    .line 117
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1}, Ldef/anz;->ip(I)Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    move-result-object p1

    return-object p1
.end method

.method public iq(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/liulishuo/filedownloader/model/a;",
            ">;"
        }
    .end annotation

    .line 121
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1}, Ldef/anz;->iq(I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public ir(I)V
    .locals 1

    .line 125
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1}, Ldef/anz;->ir(I)V

    .line 126
    invoke-direct {p0, p1}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 127
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1}, Ldef/aob;->ir(I)V

    return-void
.end method

.method public is(I)V
    .locals 1

    .line 194
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1}, Ldef/anz;->is(I)V

    .line 195
    invoke-direct {p0, p1}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 196
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1}, Ldef/aob;->is(I)V

    return-void
.end method

.method public l(IJ)V
    .locals 1

    .line 146
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1, p2, p3}, Ldef/anz;->l(IJ)V

    .line 147
    invoke-direct {p0, p1}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 148
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1, p2, p3}, Ldef/aob;->l(IJ)V

    return-void
.end method

.method public m(IJ)V
    .locals 2

    .line 226
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1, p2, p3}, Ldef/anz;->m(IJ)V

    .line 227
    invoke-direct {p0, p1}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 228
    iget-object v0, p0, Ldef/aoa;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 229
    iget-object v0, p0, Ldef/aoa;->bxp:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ne v0, p1, :cond_1

    .line 230
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Ldef/aoa;->bxq:Ljava/lang/Thread;

    .line 231
    iget-object v0, p0, Ldef/aoa;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 232
    invoke-static {}, Ljava/util/concurrent/locks/LockSupport;->park()V

    .line 233
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1, p2, p3}, Ldef/aob;->m(IJ)V

    goto :goto_0

    .line 236
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1, p2, p3}, Ldef/aob;->m(IJ)V

    .line 238
    :cond_1
    :goto_0
    iget-object p2, p0, Ldef/aoa;->bxo:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public n(IJ)V
    .locals 1

    .line 242
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1, p2, p3}, Ldef/anz;->n(IJ)V

    .line 243
    invoke-direct {p0, p1}, Ldef/aoa;->iu(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 244
    invoke-direct {p0, p1}, Ldef/aoa;->iv(I)V

    .line 246
    :cond_0
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1, p2, p3}, Ldef/aob;->n(IJ)V

    .line 247
    iget-object p2, p0, Ldef/aoa;->bxo:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public remove(I)Z
    .locals 1

    .line 171
    iget-object v0, p0, Ldef/aoa;->bxm:Ldef/aob;

    invoke-virtual {v0, p1}, Ldef/aob;->remove(I)Z

    .line 172
    iget-object v0, p0, Ldef/aoa;->bxl:Ldef/anz;

    invoke-virtual {v0, p1}, Ldef/anz;->remove(I)Z

    move-result p1

    return p1
.end method
