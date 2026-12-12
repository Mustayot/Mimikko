.class public abstract Lcom/mimikko/servant/service/filesystem/task/a;
.super Ljava/lang/Object;
.source "AbstractFileTask.java"

# interfaces
.implements Ldef/blc;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/service/filesystem/task/a$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AbstractFileTask"


# instance fields
.field private djA:J

.field private djB:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

.field private final djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

.field protected mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 25
    iput-wide v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djA:J

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djB:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/a;->mContext:Landroid/content/Context;

    .line 30
    iput-object p2, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    return-void
.end method

.method private ayy()V
    .locals 7

    .line 121
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 122
    iget-object v2, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djB:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-ne v2, v3, :cond_0

    iget-wide v2, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djA:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xc8

    cmp-long v6, v2, v4

    if-ltz v6, :cond_1

    .line 123
    :cond_0
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 124
    sget-object v3, Lcom/mimikko/servant/service/filesystem/FileManagerService;->dji:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "info"

    .line 125
    iget-object v4, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 126
    iget-object v3, p0, Lcom/mimikko/servant/service/filesystem/task/a;->mContext:Landroid/content/Context;

    invoke-static {v3}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v3

    .line 127
    invoke-virtual {v3, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 128
    iput-wide v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djA:J

    .line 129
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djB:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    :cond_1
    return-void
.end method

.method private dismiss()V
    .locals 0

    .line 117
    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->onDismissed()V

    return-void
.end method

.method public static i(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)I
    .locals 6
    .param p0    # Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 134
    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayE()J

    move-result-wide v0

    long-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayD()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayD()J

    move-result-wide v1

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x1

    :goto_0
    long-to-float p0, v1

    div-float/2addr v0, p0

    const/high16 p0, 0x42c80000    # 100.0f

    mul-float v0, v0, p0

    float-to-int p0, v0

    return p0
.end method


# virtual methods
.method public ayx()V
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PREPARE_BEGIN:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;)V

    .line 55
    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayy()V

    return-void
.end method

.method public ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    return-object v0
.end method

.method public final cancel()V
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->onCancel()V

    return-void
.end method

.method public onCancel()V
    .locals 2

    const-string v0, "AbstractFileTask"

    const-string v1, " onCancel ."

    .line 99
    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ERROR:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;)V

    .line 101
    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayy()V

    .line 102
    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->dismiss()V

    return-void
.end method

.method public onComplete()V
    .locals 2

    const-string v0, "AbstractFileTask"

    const-string v1, " onComplete ."

    .line 88
    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ERROR:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-ne v0, v1, :cond_0

    return-void

    .line 92
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;)V

    .line 93
    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayy()V

    .line 94
    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->dismiss()V

    return-void
.end method

.method protected onDismissed()V
    .locals 0

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    const-string v0, "AbstractFileTask"

    const-string v1, " onError ."

    .line 107
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 108
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 109
    iget-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ERROR:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {p1, v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;)V

    .line 110
    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayy()V

    .line 111
    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->dismiss()V

    return-void
.end method

.method public onPause()V
    .locals 2

    const-string v0, "AbstractFileTask"

    const-string v1, " onPause ."

    .line 81
    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PAUSE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;)V

    .line 83
    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayy()V

    return-void
.end method

.method public onPrepareComplete()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PREPARE_COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;)V

    .line 61
    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayy()V

    return-void
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public pause()V
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PROGRESS:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-ne v0, v1, :cond_0

    .line 44
    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->onPause()V

    :cond_0
    return-void
.end method

.method public final restart()V
    .locals 0

    .line 39
    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->onStart()V

    return-void
.end method

.method public final start()V
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayx()V

    return-void
.end method

.method public y(JJ)V
    .locals 3

    .line 69
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayD()J

    move-result-wide v0

    cmp-long v2, v0, p3

    if-lez v2, :cond_0

    .line 70
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayD()J

    move-result-wide v0

    sub-long/2addr v0, p3

    add-long/2addr p1, v0

    goto :goto_0

    .line 72
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0, p3, p4}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->cP(J)V

    .line 74
    :goto_0
    iget-object p3, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {p3, p1, p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->cQ(J)V

    .line 75
    iget-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/a;->djz:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    sget-object p2, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PROGRESS:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {p1, p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;)V

    .line 76
    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayy()V

    return-void
.end method
