.class public abstract Ldef/buc;
.super Ljava/lang/Object;

# interfaces
.implements Ldef/buv;


# static fields
.field public static final k:I = -0x2

.field public static final l:I = 0x1

.field public static final m:I = 0x2


# instance fields
.field protected n:Ldef/buo;

.field protected o:Ldef/buo;

.field protected p:Z

.field q:[F


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/buc;->n:Ldef/buo;

    iput-object v0, p0, Ldef/buc;->o:Ldef/buo;

    const/4 v1, 0x1

    iput-boolean v1, p0, Ldef/buc;->p:Z

    iput-object v0, p0, Ldef/buc;->q:[F

    return-void
.end method


# virtual methods
.method public abstract a(Ljp/live2d/b;)Ldef/buh;
.end method

.method public a(Ldef/buo;)V
    .locals 0

    iput-object p1, p0, Ldef/buc;->o:Ldef/buo;

    return-void
.end method

.method protected a(Ldef/but;)V
    .locals 2

    invoke-virtual {p1}, Ldef/but;->a()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_0

    invoke-virtual {p1}, Ldef/but;->aLM()[F

    move-result-object p1

    iput-object p1, p0, Ldef/buc;->q:[F

    :cond_0
    return-void
.end method

.method public abstract a(Ljp/live2d/b;Ldef/buh;)V
.end method

.method public abstract a(Ljp/live2d/b;Ldef/buh;[F[FIII)V
.end method

.method protected a(Ljp/live2d/b;Ldef/bvb;Ldef/buh;[Z)V
    .locals 1

    iget-object v0, p0, Ldef/buc;->q:[F

    if-nez v0, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p3, p1}, Ldef/buh;->by(F)V

    goto :goto_1

    :cond_0
    iget-object v0, p0, Ldef/buc;->q:[F

    invoke-static {p1, p2, p4, v0}, Ldef/bvn;->a(Ljp/live2d/b;Ldef/bvb;[Z[F)F

    move-result p1

    goto :goto_0

    :goto_1
    return-void
.end method

.method public abstract b()I
.end method

.method public b(Ldef/buo;)V
    .locals 0

    iput-object p1, p0, Ldef/buc;->n:Ldef/buo;

    return-void
.end method

.method public abstract b(Ljp/live2d/b;Ldef/buh;)V
.end method

.method public d()Ldef/buo;
    .locals 1

    iget-object v0, p0, Ldef/buc;->o:Ldef/buo;

    return-object v0
.end method

.method public e()Ldef/buo;
    .locals 1

    iget-object v0, p0, Ldef/buc;->n:Ldef/buo;

    return-object v0
.end method

.method public f()Z
    .locals 2

    iget-object v0, p0, Ldef/buc;->o:Ldef/buo;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/buc;->o:Ldef/buo;

    invoke-static {}, Ldef/buo;->aLC()Ldef/buo;

    move-result-object v1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public readV2(Ldef/but;)V
    .locals 1

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/buo;

    iput-object v0, p0, Ldef/buc;->n:Ldef/buo;

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/buo;

    iput-object p1, p0, Ldef/buc;->o:Ldef/buo;

    return-void
.end method
