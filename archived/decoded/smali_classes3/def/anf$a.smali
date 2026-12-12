.class public Ldef/anf$a;
.super Ldef/aor$a;
.source "FileDownloadServiceUIGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/anf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "a"
.end annotation


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 79
    invoke-direct {p0}, Ldef/aor$a;-><init>()V

    return-void
.end method


# virtual methods
.method public q(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 83
    invoke-static {}, Lcom/liulishuo/filedownloader/message/c;->UF()Lcom/liulishuo/filedownloader/message/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/liulishuo/filedownloader/message/c;->s(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    return-void
.end method
