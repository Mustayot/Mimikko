.class public Ldef/aoh$a;
.super Ljava/lang/Object;
.source "DownloadRunnable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aoh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private bwh:Ljava/lang/Boolean;

.field private byD:Ldef/aok;

.field private final byG:Ldef/aod$a;

.field private byH:Ljava/lang/Integer;

.field private path:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 175
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 176
    new-instance v0, Ldef/aod$a;

    invoke-direct {v0}, Ldef/aod$a;-><init>()V

    iput-object v0, p0, Ldef/aoh$a;->byG:Ldef/aod$a;

    return-void
.end method


# virtual methods
.method public Uj()Ldef/aoh;
    .locals 9

    .line 229
    iget-object v0, p0, Ldef/aoh$a;->byD:Ldef/aok;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aoh$a;->path:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aoh$a;->bwh:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aoh$a;->byH:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 235
    iget-object v0, p0, Ldef/aoh$a;->byG:Ldef/aod$a;

    invoke-virtual {v0}, Ldef/aod$a;->TL()Ldef/aod;

    move-result-object v4

    .line 236
    new-instance v0, Ldef/aoh;

    iget v2, v4, Ldef/aod;->bxC:I

    iget-object v1, p0, Ldef/aoh$a;->byH:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v5, p0, Ldef/aoh$a;->byD:Ldef/aok;

    iget-object v1, p0, Ldef/aoh$a;->bwh:Ljava/lang/Boolean;

    .line 237
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iget-object v7, p0, Ldef/aoh$a;->path:Ljava/lang/String;

    const/4 v8, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Ldef/aoh;-><init>(IILdef/aod;Ldef/aok;ZLjava/lang/String;Ldef/aoh$1;)V

    return-object v0

    .line 231
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Ldef/aoh$a;->byD:Ldef/aok;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Ldef/aoh$a;->path:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    iget-object v3, p0, Ldef/aoh$a;->bwh:Ljava/lang/Boolean;

    aput-object v3, v1, v2

    const-string v2, "%s %s %B"

    invoke-static {v2, v1}, Ldef/apf;->h(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public a(Ldef/aok;)Ldef/aoh$a;
    .locals 0

    .line 184
    iput-object p1, p0, Ldef/aoh$a;->byD:Ldef/aok;

    return-object p0
.end method

.method a(Ldef/aod;)Ldef/aoh;
    .locals 9

    .line 241
    new-instance v8, Ldef/aoh;

    iget v1, p1, Ldef/aod;->bxC:I

    iget-object v4, p0, Ldef/aoh$a;->byD:Ldef/aok;

    const-string v6, ""

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v0, v8

    move-object v3, p1

    invoke-direct/range {v0 .. v7}, Ldef/aoh;-><init>(IILdef/aod;Ldef/aok;ZLjava/lang/String;Ldef/aoh$1;)V

    return-object v8
.end method

.method public b(Ldef/aoe;)Ldef/aoh$a;
    .locals 1

    .line 209
    iget-object v0, p0, Ldef/aoh$a;->byG:Ldef/aod$a;

    invoke-virtual {v0, p1}, Ldef/aod$a;->a(Ldef/aoe;)Ldef/aod$a;

    return-object p0
.end method

.method public c(Lcom/liulishuo/filedownloader/model/FileDownloadHeader;)Ldef/aoh$a;
    .locals 1

    .line 204
    iget-object v0, p0, Ldef/aoh$a;->byG:Ldef/aod$a;

    invoke-virtual {v0, p1}, Ldef/aod$a;->a(Lcom/liulishuo/filedownloader/model/FileDownloadHeader;)Ldef/aod$a;

    return-object p0
.end method

.method public cm(Z)Ldef/aoh$a;
    .locals 0

    .line 219
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Ldef/aoh$a;->bwh:Ljava/lang/Boolean;

    return-object p0
.end method

.method public dA(Ljava/lang/String;)Ldef/aoh$a;
    .locals 1

    .line 199
    iget-object v0, p0, Ldef/aoh$a;->byG:Ldef/aod$a;

    invoke-virtual {v0, p1}, Ldef/aod$a;->dx(Ljava/lang/String;)Ldef/aod$a;

    return-object p0
.end method

.method public dB(Ljava/lang/String;)Ldef/aoh$a;
    .locals 0

    .line 214
    iput-object p1, p0, Ldef/aoh$a;->path:Ljava/lang/String;

    return-object p0
.end method

.method public dz(Ljava/lang/String;)Ldef/aoh$a;
    .locals 1

    .line 194
    iget-object v0, p0, Ldef/aoh$a;->byG:Ldef/aod$a;

    invoke-virtual {v0, p1}, Ldef/aod$a;->dw(Ljava/lang/String;)Ldef/aod$a;

    return-object p0
.end method

.method public ix(I)Ldef/aoh$a;
    .locals 1

    .line 189
    iget-object v0, p0, Ldef/aoh$a;->byG:Ldef/aod$a;

    invoke-virtual {v0, p1}, Ldef/aod$a;->iw(I)Ldef/aod$a;

    return-object p0
.end method

.method public k(Ljava/lang/Integer;)Ldef/aoh$a;
    .locals 0

    .line 224
    iput-object p1, p0, Ldef/aoh$a;->byH:Ljava/lang/Integer;

    return-object p0
.end method
