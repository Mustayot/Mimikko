.class public Lcom/liulishuo/filedownloader/services/i$a;
.super Ljava/lang/Object;
.source "ForegroundServiceConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/liulishuo/filedownloader/services/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private aIU:I

.field private aIW:Landroid/app/Notification;

.field private bBa:Ljava/lang/String;

.field private bBb:Ljava/lang/String;

.field private bBc:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Vs()Lcom/liulishuo/filedownloader/services/i;
    .locals 2

    .line 143
    new-instance v0, Lcom/liulishuo/filedownloader/services/i;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/liulishuo/filedownloader/services/i;-><init>(Lcom/liulishuo/filedownloader/services/i$1;)V

    .line 144
    iget-object v1, p0, Lcom/liulishuo/filedownloader/services/i$a;->bBa:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, "filedownloader_channel"

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/liulishuo/filedownloader/services/i$a;->bBa:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Lcom/liulishuo/filedownloader/services/i;->dH(Ljava/lang/String;)V

    .line 146
    iget-object v1, p0, Lcom/liulishuo/filedownloader/services/i$a;->bBb:Ljava/lang/String;

    if-nez v1, :cond_1

    const-string v1, "Filedownloader"

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/liulishuo/filedownloader/services/i$a;->bBb:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v1}, Lcom/liulishuo/filedownloader/services/i;->dI(Ljava/lang/String;)V

    .line 148
    iget v1, p0, Lcom/liulishuo/filedownloader/services/i$a;->aIU:I

    if-nez v1, :cond_2

    const v1, 0x1080002

    goto :goto_2

    :cond_2
    iget v1, p0, Lcom/liulishuo/filedownloader/services/i$a;->aIU:I

    :goto_2
    invoke-virtual {v0, v1}, Lcom/liulishuo/filedownloader/services/i;->iR(I)V

    .line 150
    iget-boolean v1, p0, Lcom/liulishuo/filedownloader/services/i$a;->bBc:Z

    invoke-virtual {v0, v1}, Lcom/liulishuo/filedownloader/services/i;->cq(Z)V

    .line 151
    iget-object v1, p0, Lcom/liulishuo/filedownloader/services/i$a;->aIW:Landroid/app/Notification;

    invoke-virtual {v0, v1}, Lcom/liulishuo/filedownloader/services/i;->a(Landroid/app/Notification;)V

    return-object v0
.end method

.method public b(Landroid/app/Notification;)Lcom/liulishuo/filedownloader/services/i$a;
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/i$a;->aIW:Landroid/app/Notification;

    return-object p0
.end method

.method public cr(Z)Lcom/liulishuo/filedownloader/services/i$a;
    .locals 0

    .line 138
    iput-boolean p1, p0, Lcom/liulishuo/filedownloader/services/i$a;->bBc:Z

    return-object p0
.end method

.method public dJ(Ljava/lang/String;)Lcom/liulishuo/filedownloader/services/i$a;
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/i$a;->bBa:Ljava/lang/String;

    return-object p0
.end method

.method public dK(Ljava/lang/String;)Lcom/liulishuo/filedownloader/services/i$a;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/i$a;->bBb:Ljava/lang/String;

    return-object p0
.end method

.method public iS(I)Lcom/liulishuo/filedownloader/services/i$a;
    .locals 0

    .line 118
    iput p1, p0, Lcom/liulishuo/filedownloader/services/i$a;->aIU:I

    return-object p0
.end method
