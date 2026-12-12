.class public Lcom/liulishuo/filedownloader/services/c$a;
.super Ljava/lang/Object;
.source "DownloadMgrInitialParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/liulishuo/filedownloader/services/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field bAG:Ldef/apb$c;

.field bAH:Ljava/lang/Integer;

.field bAI:Ldef/apb$e;

.field bAJ:Ldef/apb$b;

.field bAK:Ldef/apb$a;

.field bAL:Ldef/apb$d;

.field bAM:Lcom/liulishuo/filedownloader/services/i;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/liulishuo/filedownloader/services/i;)Lcom/liulishuo/filedownloader/services/c$a;
    .locals 0

    .line 324
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAM:Lcom/liulishuo/filedownloader/services/i;

    return-object p0
.end method

.method public a(Ldef/apb$a;)Lcom/liulishuo/filedownloader/services/c$a;
    .locals 0

    .line 230
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAK:Ldef/apb$a;

    return-object p0
.end method

.method public a(Ldef/apb$b;)Lcom/liulishuo/filedownloader/services/c$a;
    .locals 0

    .line 315
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAJ:Ldef/apb$b;

    return-object p0
.end method

.method public a(Ldef/apb$c;)Lcom/liulishuo/filedownloader/services/c$a;
    .locals 0

    .line 251
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAG:Ldef/apb$c;

    return-object p0
.end method

.method public a(Ldef/apb$d;)Lcom/liulishuo/filedownloader/services/c$a;
    .locals 0

    .line 217
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAL:Ldef/apb$d;

    return-object p0
.end method

.method public a(Ldef/apb$e;)Lcom/liulishuo/filedownloader/services/c$a;
    .locals 1

    .line 287
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAI:Ldef/apb$e;

    .line 288
    iget-object p1, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAI:Ldef/apb$e;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAI:Ldef/apb$e;

    invoke-interface {p1}, Ldef/apb$e;->Vu()Z

    move-result p1

    if-nez p1, :cond_1

    .line 289
    invoke-static {}, Ldef/apd;->Vw()Ldef/apd;

    move-result-object p1

    iget-boolean p1, p1, Ldef/apd;->bBC:Z

    if-eqz p1, :cond_0

    goto :goto_0

    .line 290
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Since the provided FileDownloadOutputStream does not support the seek function, if FileDownloader pre-allocates file size at the beginning of the download, it will can not be resumed from the breakpoint. If you need to ensure that the resumption is available, please add and set the value of \'file.non-pre-allocation\' field to \'true\' in the \'filedownloader.properties\' file which is in your application assets folder manually for resolving this problem."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-object p0
.end method

.method public commit()V
    .locals 0

    return-void
.end method

.method public iO(I)Lcom/liulishuo/filedownloader/services/c$a;
    .locals 0

    if-lez p1, :cond_0

    .line 271
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAH:Ljava/lang/Integer;

    :cond_0
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, "component: database[%s], maxNetworkCount[%s], outputStream[%s], connection[%s], connectionCountAdapter[%s]"

    const/4 v1, 0x5

    .line 335
    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAG:Ldef/apb$c;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAH:Ljava/lang/Integer;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAI:Ldef/apb$e;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAJ:Ldef/apb$b;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/liulishuo/filedownloader/services/c$a;->bAK:Ldef/apb$a;

    const/4 v3, 0x4

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ldef/apf;->h(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
