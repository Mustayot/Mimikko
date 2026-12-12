.class public Ldef/and;
.super Ljava/lang/Object;
.source "FileDownloadServiceProxy.java"

# interfaces
.implements Ldef/ank;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/and$a;
    }
.end annotation


# instance fields
.field private final bwm:Ldef/ank;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    invoke-static {}, Ldef/apd;->Vw()Ldef/apd;

    move-result-object v0

    iget-boolean v0, v0, Ldef/apd;->bBA:Z

    if-eqz v0, :cond_0

    new-instance v0, Ldef/ane;

    invoke-direct {v0}, Ldef/ane;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v0, Ldef/anf;

    invoke-direct {v0}, Ldef/anf;-><init>()V

    :goto_0
    iput-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    return-void
.end method

.method synthetic constructor <init>(Ldef/and$1;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ldef/and;-><init>()V

    return-void
.end method

.method public static SQ()Ldef/and;
    .locals 1

    .line 43
    invoke-static {}, Ldef/and$a;->SV()Ldef/and;

    move-result-object v0

    return-object v0
.end method

.method public static SR()Lcom/liulishuo/filedownloader/services/e$a;
    .locals 1

    .line 48
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    iget-object v0, v0, Ldef/and;->bwm:Ldef/ank;

    instance-of v0, v0, Ldef/ane;

    if-eqz v0, :cond_0

    .line 49
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    iget-object v0, v0, Ldef/and;->bwm:Ldef/ank;

    check-cast v0, Lcom/liulishuo/filedownloader/services/e$a;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public I(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 80
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1, p2}, Ldef/ank;->I(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public SS()V
    .locals 1

    .line 100
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0}, Ldef/ank;->SS()V

    return-void
.end method

.method public ST()V
    .locals 1

    .line 150
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0}, Ldef/ank;->ST()V

    return-void
.end method

.method public SU()Z
    .locals 1

    .line 155
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0}, Ldef/ank;->SU()Z

    move-result v0

    return v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;ZIIIZLcom/liulishuo/filedownloader/model/FileDownloadHeader;Z)Z
    .locals 11

    move-object v0, p0

    .line 68
    iget-object v1, v0, Ldef/and;->bwm:Ldef/ank;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    invoke-interface/range {v1 .. v10}, Ldef/ank;->a(Ljava/lang/String;Ljava/lang/String;ZIIIZLcom/liulishuo/filedownloader/model/FileDownloadHeader;Z)Z

    move-result v1

    return v1
.end method

.method public b(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 1

    .line 120
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1, p2}, Ldef/ank;->b(Landroid/content/Context;Ljava/lang/Runnable;)V

    return-void
.end method

.method public bB(Landroid/content/Context;)V
    .locals 1

    .line 115
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1}, Ldef/ank;->bB(Landroid/content/Context;)V

    return-void
.end method

.method public bC(Landroid/content/Context;)V
    .locals 1

    .line 125
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1}, Ldef/ank;->bC(Landroid/content/Context;)V

    return-void
.end method

.method public hQ(I)J
    .locals 2

    .line 90
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1}, Ldef/ank;->hQ(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public hZ(I)Z
    .locals 1

    .line 75
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1}, Ldef/ank;->hZ(I)Z

    move-result p1

    return p1
.end method

.method public ia(I)J
    .locals 2

    .line 85
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1}, Ldef/ank;->ia(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public ib(I)B
    .locals 1

    .line 95
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1}, Ldef/ank;->ib(I)B

    move-result p1

    return p1
.end method

.method public ic(I)Z
    .locals 1

    .line 140
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1}, Ldef/ank;->ic(I)Z

    move-result p1

    return p1
.end method

.method public id(I)Z
    .locals 1

    .line 145
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1}, Ldef/ank;->id(I)Z

    move-result p1

    return p1
.end method

.method public isConnected()Z
    .locals 1

    .line 110
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0}, Ldef/ank;->isConnected()Z

    move-result v0

    return v0
.end method

.method public isIdle()Z
    .locals 1

    .line 105
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0}, Ldef/ank;->isIdle()Z

    move-result v0

    return v0
.end method

.method public startForeground(ILandroid/app/Notification;)V
    .locals 1

    .line 130
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1, p2}, Ldef/ank;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method

.method public stopForeground(Z)V
    .locals 1

    .line 135
    iget-object v0, p0, Ldef/and;->bwm:Ldef/ank;

    invoke-interface {v0, p1}, Ldef/ank;->stopForeground(Z)V

    return-void
.end method
