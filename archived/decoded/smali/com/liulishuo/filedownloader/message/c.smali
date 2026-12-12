.class public Lcom/liulishuo/filedownloader/message/c;
.super Ljava/lang/Object;
.source "MessageSnapshotFlow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/liulishuo/filedownloader/message/c$b;,
        Lcom/liulishuo/filedownloader/message/c$a;
    }
.end annotation


# instance fields
.field private volatile bzI:Lcom/liulishuo/filedownloader/message/e;

.field private volatile bzJ:Lcom/liulishuo/filedownloader/message/c$b;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static UF()Lcom/liulishuo/filedownloader/message/c;
    .locals 1

    .line 34
    invoke-static {}, Lcom/liulishuo/filedownloader/message/c$a;->UG()Lcom/liulishuo/filedownloader/message/c;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a(Lcom/liulishuo/filedownloader/message/c$b;)V
    .locals 2

    .line 38
    iput-object p1, p0, Lcom/liulishuo/filedownloader/message/c;->bzJ:Lcom/liulishuo/filedownloader/message/c$b;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 40
    iput-object p1, p0, Lcom/liulishuo/filedownloader/message/c;->bzI:Lcom/liulishuo/filedownloader/message/e;

    goto :goto_0

    .line 42
    :cond_0
    new-instance v0, Lcom/liulishuo/filedownloader/message/e;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p1}, Lcom/liulishuo/filedownloader/message/e;-><init>(ILcom/liulishuo/filedownloader/message/c$b;)V

    iput-object v0, p0, Lcom/liulishuo/filedownloader/message/c;->bzI:Lcom/liulishuo/filedownloader/message/e;

    :goto_0
    return-void
.end method

.method public s(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V
    .locals 1

    .line 47
    instance-of v0, p1, Lcom/liulishuo/filedownloader/message/a;

    if-eqz v0, :cond_0

    .line 48
    iget-object v0, p0, Lcom/liulishuo/filedownloader/message/c;->bzJ:Lcom/liulishuo/filedownloader/message/c$b;

    if-eqz v0, :cond_1

    .line 49
    iget-object v0, p0, Lcom/liulishuo/filedownloader/message/c;->bzJ:Lcom/liulishuo/filedownloader/message/c$b;

    invoke-interface {v0, p1}, Lcom/liulishuo/filedownloader/message/c$b;->r(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    goto :goto_0

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/liulishuo/filedownloader/message/c;->bzI:Lcom/liulishuo/filedownloader/message/e;

    if-eqz v0, :cond_1

    .line 53
    iget-object v0, p0, Lcom/liulishuo/filedownloader/message/c;->bzI:Lcom/liulishuo/filedownloader/message/e;

    invoke-virtual {v0, p1}, Lcom/liulishuo/filedownloader/message/e;->u(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    :cond_1
    :goto_0
    return-void
.end method
