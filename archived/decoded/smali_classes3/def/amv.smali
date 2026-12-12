.class public Ldef/amv;
.super Ljava/lang/Object;
.source "FileDownloadLineAsync.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ILandroid/app/Notification;)Z
    .locals 2

    .line 31
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0}, Ldef/anh;->Tk()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 32
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/anh;->startForeground(ILandroid/app/Notification;)V

    const/4 p1, 0x1

    return p1

    .line 35
    :cond_0
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    new-instance v1, Ldef/amv$1;

    invoke-direct {v1, p0, p1, p2}, Ldef/amv$1;-><init>(Ldef/amv;ILandroid/app/Notification;)V

    invoke-virtual {v0, v1}, Ldef/anh;->s(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    return p1
.end method
