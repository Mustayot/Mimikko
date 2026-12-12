.class public Lcom/liulishuo/filedownloader/message/e;
.super Ljava/lang/Object;
.source "MessageSnapshotThreadPool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/liulishuo/filedownloader/message/e$a;
    }
.end annotation


# instance fields
.field private final bzJ:Lcom/liulishuo/filedownloader/message/c$b;

.field private final bzL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/liulishuo/filedownloader/message/e$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ILcom/liulishuo/filedownloader/message/c$b;)V
    .locals 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p2, p0, Lcom/liulishuo/filedownloader/message/e;->bzJ:Lcom/liulishuo/filedownloader/message/c$b;

    .line 37
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/liulishuo/filedownloader/message/e;->bzL:Ljava/util/List;

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_0

    .line 39
    iget-object v0, p0, Lcom/liulishuo/filedownloader/message/e;->bzL:Ljava/util/List;

    new-instance v1, Lcom/liulishuo/filedownloader/message/e$a;

    invoke-direct {v1, p0, p2}, Lcom/liulishuo/filedownloader/message/e$a;-><init>(Lcom/liulishuo/filedownloader/message/e;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/liulishuo/filedownloader/message/e;)Lcom/liulishuo/filedownloader/message/c$b;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/liulishuo/filedownloader/message/e;->bzJ:Lcom/liulishuo/filedownloader/message/c$b;

    return-object p0
.end method


# virtual methods
.method public u(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V
    .locals 7

    const/4 v0, 0x0

    .line 46
    :try_start_0
    iget-object v1, p0, Lcom/liulishuo/filedownloader/message/e;->bzL:Ljava/util/List;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 47
    :try_start_1
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->getId()I

    move-result v2

    .line 50
    iget-object v3, p0, Lcom/liulishuo/filedownloader/message/e;->bzL:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/liulishuo/filedownloader/message/e$a;

    .line 51
    invoke-static {v4}, Lcom/liulishuo/filedownloader/message/e$a;->a(Lcom/liulishuo/filedownloader/message/e$a;)Ljava/util/List;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v0, v4

    :cond_1
    if-nez v0, :cond_5

    const/4 v3, 0x0

    .line 61
    iget-object v4, p0, Lcom/liulishuo/filedownloader/message/e;->bzL:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/liulishuo/filedownloader/message/e$a;

    .line 62
    invoke-static {v5}, Lcom/liulishuo/filedownloader/message/e$a;->a(Lcom/liulishuo/filedownloader/message/e$a;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-gtz v6, :cond_3

    move-object v0, v5

    goto :goto_1

    :cond_3
    if-eqz v3, :cond_4

    .line 68
    invoke-static {v5}, Lcom/liulishuo/filedownloader/message/e$a;->a(Lcom/liulishuo/filedownloader/message/e$a;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v6, v3, :cond_2

    .line 69
    :cond_4
    invoke-static {v5}, Lcom/liulishuo/filedownloader/message/e$a;->a(Lcom/liulishuo/filedownloader/message/e$a;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    move-object v0, v5

    goto :goto_0

    .line 76
    :cond_5
    :goto_1
    invoke-virtual {v0, v2}, Lcom/liulishuo/filedownloader/message/e$a;->iC(I)V

    .line 77
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 80
    invoke-virtual {v0, p1}, Lcom/liulishuo/filedownloader/message/e$a;->u(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    return-void

    :catchall_0
    move-exception v2

    .line 77
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v1

    .line 80
    invoke-virtual {v0, p1}, Lcom/liulishuo/filedownloader/message/e$a;->u(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    throw v1
.end method
