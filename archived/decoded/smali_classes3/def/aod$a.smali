.class Ldef/aod$a;
.super Ljava/lang/Object;
.source "ConnectTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private bxD:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

.field private bxH:Ljava/lang/Integer;

.field private bxI:Ldef/aoe;

.field private etag:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method TL()Ldef/aod;
    .locals 8

    .line 219
    iget-object v0, p0, Ldef/aod$a;->bxH:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aod$a;->bxI:Ldef/aoe;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aod$a;->url:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 223
    new-instance v0, Ldef/aod;

    iget-object v2, p0, Ldef/aod$a;->bxI:Ldef/aoe;

    iget-object v1, p0, Ldef/aod$a;->bxH:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, p0, Ldef/aod$a;->url:Ljava/lang/String;

    iget-object v5, p0, Ldef/aod$a;->etag:Ljava/lang/String;

    iget-object v6, p0, Ldef/aod$a;->bxD:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    const/4 v7, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ldef/aod;-><init>(Ldef/aoe;ILjava/lang/String;Ljava/lang/String;Lcom/liulishuo/filedownloader/model/FileDownloadHeader;Ldef/aod$1;)V

    return-object v0

    .line 220
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public a(Lcom/liulishuo/filedownloader/model/FileDownloadHeader;)Ldef/aod$a;
    .locals 0

    .line 209
    iput-object p1, p0, Ldef/aod$a;->bxD:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    return-object p0
.end method

.method public a(Ldef/aoe;)Ldef/aod$a;
    .locals 0

    .line 214
    iput-object p1, p0, Ldef/aod$a;->bxI:Ldef/aoe;

    return-object p0
.end method

.method public dw(Ljava/lang/String;)Ldef/aod$a;
    .locals 0

    .line 199
    iput-object p1, p0, Ldef/aod$a;->url:Ljava/lang/String;

    return-object p0
.end method

.method public dx(Ljava/lang/String;)Ldef/aod$a;
    .locals 0

    .line 204
    iput-object p1, p0, Ldef/aod$a;->etag:Ljava/lang/String;

    return-object p0
.end method

.method public iw(I)Ldef/aod$a;
    .locals 0

    .line 194
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Ldef/aod$a;->bxH:Ljava/lang/Integer;

    return-object p0
.end method
