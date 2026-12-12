.class public Ldef/bud;
.super Ljava/lang/Object;

# interfaces
.implements Ldef/buv;


# instance fields
.field a:F

.field b:F

.field c:F

.field d:F

.field e:F

.field f:Z

.field g:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ldef/bud;->a:F

    iput v0, p0, Ldef/bud;->b:F

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Ldef/bud;->c:F

    iput v1, p0, Ldef/bud;->d:F

    iput v0, p0, Ldef/bud;->e:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/bud;->f:Z

    iput-boolean v0, p0, Ldef/bud;->g:Z

    return-void
.end method


# virtual methods
.method a()V
    .locals 5

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "\u539f\u70b9(%7.2f,%7.2f) \u62e1\u5927(%7.2f,%7.2f) \u56de\u8ee2(%5.1f\u5ea6)\n"

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/Object;

    iget v3, p0, Ldef/bud;->a:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget v3, p0, Ldef/bud;->b:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    iget v3, p0, Ldef/bud;->c:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    iget v3, p0, Ldef/bud;->d:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x3

    aput-object v3, v2, v4

    iget v3, p0, Ldef/bud;->e:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x4

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    return-void
.end method

.method a(Ldef/bud;)V
    .locals 1

    iget v0, p1, Ldef/bud;->a:F

    iput v0, p0, Ldef/bud;->a:F

    iget v0, p1, Ldef/bud;->b:F

    iput v0, p0, Ldef/bud;->b:F

    iget v0, p1, Ldef/bud;->c:F

    iput v0, p0, Ldef/bud;->c:F

    iget v0, p1, Ldef/bud;->d:F

    iput v0, p0, Ldef/bud;->d:F

    iget v0, p1, Ldef/bud;->e:F

    iput v0, p0, Ldef/bud;->e:F

    iget-boolean v0, p1, Ldef/bud;->f:Z

    iput-boolean v0, p0, Ldef/bud;->f:Z

    iget-boolean p1, p1, Ldef/bud;->g:Z

    iput-boolean p1, p0, Ldef/bud;->g:Z

    return-void
.end method

.method public readV2(Ldef/but;)V
    .locals 2

    invoke-virtual {p1}, Ldef/but;->Wi()F

    move-result v0

    iput v0, p0, Ldef/bud;->a:F

    invoke-virtual {p1}, Ldef/but;->Wi()F

    move-result v0

    iput v0, p0, Ldef/bud;->b:F

    invoke-virtual {p1}, Ldef/but;->Wi()F

    move-result v0

    iput v0, p0, Ldef/bud;->c:F

    invoke-virtual {p1}, Ldef/but;->Wi()F

    move-result v0

    iput v0, p0, Ldef/bud;->d:F

    invoke-virtual {p1}, Ldef/but;->Wi()F

    move-result v0

    iput v0, p0, Ldef/bud;->e:F

    invoke-virtual {p1}, Ldef/but;->a()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_0

    invoke-virtual {p1}, Ldef/but;->i()Z

    move-result v0

    iput-boolean v0, p0, Ldef/bud;->f:Z

    invoke-virtual {p1}, Ldef/but;->i()Z

    move-result p1

    iput-boolean p1, p0, Ldef/bud;->g:Z

    :cond_0
    return-void
.end method
