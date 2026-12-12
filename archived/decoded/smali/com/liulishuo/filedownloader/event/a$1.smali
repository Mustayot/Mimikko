.class Lcom/liulishuo/filedownloader/event/a$1;
.super Ljava/lang/Object;
.source "DownloadEventPoolImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/liulishuo/filedownloader/event/a;->c(Lcom/liulishuo/filedownloader/event/c;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bzi:Lcom/liulishuo/filedownloader/event/c;

.field final synthetic bzj:Lcom/liulishuo/filedownloader/event/a;


# direct methods
.method constructor <init>(Lcom/liulishuo/filedownloader/event/a;Lcom/liulishuo/filedownloader/event/c;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/liulishuo/filedownloader/event/a$1;->bzj:Lcom/liulishuo/filedownloader/event/a;

    iput-object p2, p0, Lcom/liulishuo/filedownloader/event/a$1;->bzi:Lcom/liulishuo/filedownloader/event/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 119
    iget-object v0, p0, Lcom/liulishuo/filedownloader/event/a$1;->bzj:Lcom/liulishuo/filedownloader/event/a;

    iget-object v1, p0, Lcom/liulishuo/filedownloader/event/a$1;->bzi:Lcom/liulishuo/filedownloader/event/c;

    invoke-virtual {v0, v1}, Lcom/liulishuo/filedownloader/event/a;->b(Lcom/liulishuo/filedownloader/event/c;)Z

    return-void
.end method
