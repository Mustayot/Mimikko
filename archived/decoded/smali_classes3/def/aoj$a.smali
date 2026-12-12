.class public Ldef/aoj$a;
.super Ljava/lang/Object;
.source "FetchDataTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aoj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field bwh:Ljava/lang/Boolean;

.field bxH:Ljava/lang/Integer;

.field bxI:Ldef/aoe;

.field byD:Ldef/aok;

.field byH:Ljava/lang/Integer;

.field bzb:Ldef/anv;

.field bzf:Ldef/aoh;

.field path:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Uw()Ldef/aoj;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 304
    iget-object v0, p0, Ldef/aoj$a;->bwh:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aoj$a;->bzb:Ldef/anv;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aoj$a;->bxI:Ldef/aoe;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aoj$a;->byD:Ldef/aok;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aoj$a;->path:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aoj$a;->bxH:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aoj$a;->byH:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 310
    new-instance v0, Ldef/aoj;

    iget-object v2, p0, Ldef/aoj$a;->bzb:Ldef/anv;

    iget-object v3, p0, Ldef/aoj$a;->bxI:Ldef/aoe;

    iget-object v4, p0, Ldef/aoj$a;->bzf:Ldef/aoh;

    iget-object v1, p0, Ldef/aoj$a;->bxH:Ljava/lang/Integer;

    .line 311
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v1, p0, Ldef/aoj$a;->byH:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget-object v1, p0, Ldef/aoj$a;->bwh:Ljava/lang/Boolean;

    .line 312
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    iget-object v8, p0, Ldef/aoj$a;->byD:Ldef/aok;

    iget-object v9, p0, Ldef/aoj$a;->path:Ljava/lang/String;

    const/4 v10, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v10}, Ldef/aoj;-><init>(Ldef/anv;Ldef/aoe;Ldef/aoh;IIZLdef/aok;Ljava/lang/String;Ldef/aoj$1;)V

    return-object v0

    .line 307
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public a(Ldef/aoh;)Ldef/aoj$a;
    .locals 0

    .line 289
    iput-object p1, p0, Ldef/aoj$a;->bzf:Ldef/aoh;

    return-object p0
.end method

.method public b(Ldef/aok;)Ldef/aoj$a;
    .locals 0

    .line 274
    iput-object p1, p0, Ldef/aoj$a;->byD:Ldef/aok;

    return-object p0
.end method

.method public c(Ldef/aoe;)Ldef/aoj$a;
    .locals 0

    .line 269
    iput-object p1, p0, Ldef/aoj$a;->bxI:Ldef/aoe;

    return-object p0
.end method

.method public co(Z)Ldef/aoj$a;
    .locals 0

    .line 284
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Ldef/aoj$a;->bwh:Ljava/lang/Boolean;

    return-object p0
.end method

.method public dC(Ljava/lang/String;)Ldef/aoj$a;
    .locals 0

    .line 279
    iput-object p1, p0, Ldef/aoj$a;->path:Ljava/lang/String;

    return-object p0
.end method

.method public e(Ldef/anv;)Ldef/aoj$a;
    .locals 0

    .line 264
    iput-object p1, p0, Ldef/aoj$a;->bzb:Ldef/anv;

    return-object p0
.end method

.method public iA(I)Ldef/aoj$a;
    .locals 0

    .line 299
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Ldef/aoj$a;->bxH:Ljava/lang/Integer;

    return-object p0
.end method

.method public iz(I)Ldef/aoj$a;
    .locals 0

    .line 294
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Ldef/aoj$a;->byH:Ljava/lang/Integer;

    return-object p0
.end method
