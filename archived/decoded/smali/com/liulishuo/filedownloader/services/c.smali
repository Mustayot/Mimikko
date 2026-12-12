.class public Lcom/liulishuo/filedownloader/services/c;
.super Ljava/lang/Object;
.source "DownloadMgrInitialParams.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/liulishuo/filedownloader/services/c$a;
    }
.end annotation


# instance fields
.field private final bAF:Lcom/liulishuo/filedownloader/services/c$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    return-void
.end method

.method public constructor <init>(Lcom/liulishuo/filedownloader/services/c$a;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    return-void
.end method

.method private Ve()Lcom/liulishuo/filedownloader/services/i;
    .locals 2

    .line 175
    new-instance v0, Lcom/liulishuo/filedownloader/services/i$a;

    invoke-direct {v0}, Lcom/liulishuo/filedownloader/services/i$a;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/liulishuo/filedownloader/services/i$a;->cr(Z)Lcom/liulishuo/filedownloader/services/i$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/liulishuo/filedownloader/services/i$a;->Vs()Lcom/liulishuo/filedownloader/services/i;

    move-result-object v0

    return-object v0
.end method

.method private Vf()Ldef/apb$d;
    .locals 1

    .line 179
    new-instance v0, Lcom/liulishuo/filedownloader/services/b;

    invoke-direct {v0}, Lcom/liulishuo/filedownloader/services/b;-><init>()V

    return-object v0
.end method

.method private Vg()I
    .locals 1

    .line 183
    invoke-static {}, Ldef/apd;->Vw()Ldef/apd;

    move-result-object v0

    iget v0, v0, Ldef/apd;->bBB:I

    return v0
.end method

.method private Vh()Ldef/any;
    .locals 1

    .line 187
    new-instance v0, Ldef/aoa;

    invoke-direct {v0}, Ldef/aoa;-><init>()V

    return-object v0
.end method

.method private Vi()Ldef/apb$e;
    .locals 1

    .line 191
    new-instance v0, Ldef/aox$a;

    invoke-direct {v0}, Ldef/aox$a;-><init>()V

    return-object v0
.end method

.method private Vj()Ldef/apb$b;
    .locals 1

    .line 195
    new-instance v0, Ldef/anw$b;

    invoke-direct {v0}, Ldef/anw$b;-><init>()V

    return-object v0
.end method

.method private Vk()Ldef/apb$a;
    .locals 1

    .line 199
    new-instance v0, Ldef/anu;

    invoke-direct {v0}, Ldef/anu;-><init>()V

    return-object v0
.end method


# virtual methods
.method public TS()I
    .locals 4

    .line 48
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    if-nez v0, :cond_0

    .line 49
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vg()I

    move-result v0

    return v0

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    iget-object v0, v0, Lcom/liulishuo/filedownloader/services/c$a;->bAH:Ljava/lang/Integer;

    if-eqz v0, :cond_2

    .line 55
    sget-boolean v1, Ldef/apc;->bBo:Z

    if-eqz v1, :cond_1

    const-string v1, "initial FileDownloader manager with the customize maxNetworkThreadCount: %d"

    const/4 v2, 0x1

    .line 56
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {p0, v1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 61
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ldef/apd;->iT(I)I

    move-result v0

    return v0

    .line 63
    :cond_2
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vg()I

    move-result v0

    return v0
.end method

.method public UY()Ldef/any;
    .locals 4

    .line 69
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    iget-object v0, v0, Lcom/liulishuo/filedownloader/services/c$a;->bAG:Ldef/apb$c;

    if-nez v0, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    iget-object v0, v0, Lcom/liulishuo/filedownloader/services/c$a;->bAG:Ldef/apb$c;

    invoke-interface {v0}, Ldef/apb$c;->TF()Ldef/any;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 75
    sget-boolean v1, Ldef/apc;->bBo:Z

    if-eqz v1, :cond_1

    const-string v1, "initial FileDownloader manager with the customize database: %s"

    const/4 v2, 0x1

    .line 76
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {p0, v1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-object v0

    .line 81
    :cond_2
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vh()Ldef/any;

    move-result-object v0

    return-object v0

    .line 70
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vh()Ldef/any;

    move-result-object v0

    return-object v0
.end method

.method public UZ()Ldef/apb$e;
    .locals 4

    .line 87
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    if-nez v0, :cond_0

    .line 88
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vi()Ldef/apb$e;

    move-result-object v0

    return-object v0

    .line 91
    :cond_0
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    iget-object v0, v0, Lcom/liulishuo/filedownloader/services/c$a;->bAI:Ldef/apb$e;

    if-eqz v0, :cond_2

    .line 94
    sget-boolean v1, Ldef/apc;->bBo:Z

    if-eqz v1, :cond_1

    const-string v1, "initial FileDownloader manager with the customize output stream: %s"

    const/4 v2, 0x1

    .line 95
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {p0, v1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-object v0

    .line 100
    :cond_2
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vi()Ldef/apb$e;

    move-result-object v0

    return-object v0
.end method

.method public Va()Ldef/apb$b;
    .locals 4

    .line 105
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    if-nez v0, :cond_0

    .line 106
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vj()Ldef/apb$b;

    move-result-object v0

    return-object v0

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    iget-object v0, v0, Lcom/liulishuo/filedownloader/services/c$a;->bAJ:Ldef/apb$b;

    if-eqz v0, :cond_2

    .line 112
    sget-boolean v1, Ldef/apc;->bBo:Z

    if-eqz v1, :cond_1

    const-string v1, "initial FileDownloader manager with the customize connection creator: %s"

    const/4 v2, 0x1

    .line 113
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {p0, v1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-object v0

    .line 118
    :cond_2
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vj()Ldef/apb$b;

    move-result-object v0

    return-object v0
.end method

.method public Vb()Ldef/apb$a;
    .locals 4

    .line 123
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    if-nez v0, :cond_0

    .line 124
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vk()Ldef/apb$a;

    move-result-object v0

    return-object v0

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    iget-object v0, v0, Lcom/liulishuo/filedownloader/services/c$a;->bAK:Ldef/apb$a;

    if-eqz v0, :cond_2

    .line 129
    sget-boolean v1, Ldef/apc;->bBo:Z

    if-eqz v1, :cond_1

    const-string v1, "initial FileDownloader manager with the customize connection count adapter: %s"

    const/4 v2, 0x1

    .line 130
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {p0, v1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-object v0

    .line 135
    :cond_2
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vk()Ldef/apb$a;

    move-result-object v0

    return-object v0
.end method

.method public Vc()Ldef/apb$d;
    .locals 4

    .line 140
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    if-nez v0, :cond_0

    .line 141
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vf()Ldef/apb$d;

    move-result-object v0

    return-object v0

    .line 144
    :cond_0
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    iget-object v0, v0, Lcom/liulishuo/filedownloader/services/c$a;->bAL:Ldef/apb$d;

    if-eqz v0, :cond_2

    .line 146
    sget-boolean v1, Ldef/apc;->bBo:Z

    if-eqz v1, :cond_1

    const-string v1, "initial FileDownloader manager with the customize id generator: %s"

    const/4 v2, 0x1

    .line 147
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {p0, v1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-object v0

    .line 153
    :cond_2
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Vf()Ldef/apb$d;

    move-result-object v0

    return-object v0
.end method

.method public Vd()Lcom/liulishuo/filedownloader/services/i;
    .locals 4

    .line 158
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    if-nez v0, :cond_0

    .line 159
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Ve()Lcom/liulishuo/filedownloader/services/i;

    move-result-object v0

    return-object v0

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/c;->bAF:Lcom/liulishuo/filedownloader/services/c$a;

    iget-object v0, v0, Lcom/liulishuo/filedownloader/services/c$a;->bAM:Lcom/liulishuo/filedownloader/services/i;

    if-eqz v0, :cond_2

    .line 164
    sget-boolean v1, Ldef/apc;->bBo:Z

    if-eqz v1, :cond_1

    const-string v1, "initial FileDownloader manager with the customize foreground service config: %s"

    const/4 v2, 0x1

    .line 165
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {p0, v1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-object v0

    .line 170
    :cond_2
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c;->Ve()Lcom/liulishuo/filedownloader/services/i;

    move-result-object v0

    return-object v0
.end method
