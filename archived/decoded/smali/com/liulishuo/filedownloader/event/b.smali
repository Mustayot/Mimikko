.class public Lcom/liulishuo/filedownloader/event/b;
.super Lcom/liulishuo/filedownloader/event/e;
.source "DownloadEventSampleListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/liulishuo/filedownloader/event/b$a;
    }
.end annotation


# instance fields
.field private final bzk:Lcom/liulishuo/filedownloader/event/b$a;


# direct methods
.method public constructor <init>(Lcom/liulishuo/filedownloader/event/b$a;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/event/e;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/liulishuo/filedownloader/event/b;->bzk:Lcom/liulishuo/filedownloader/event/b$a;

    return-void
.end method


# virtual methods
.method public a(Lcom/liulishuo/filedownloader/event/c;)Z
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/liulishuo/filedownloader/event/b;->bzk:Lcom/liulishuo/filedownloader/event/b$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/liulishuo/filedownloader/event/b;->bzk:Lcom/liulishuo/filedownloader/event/b$a;

    invoke-interface {v0, p1}, Lcom/liulishuo/filedownloader/event/b$a;->a(Lcom/liulishuo/filedownloader/event/c;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
