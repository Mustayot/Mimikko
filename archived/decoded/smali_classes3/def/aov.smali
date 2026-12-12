.class public abstract Ldef/aov;
.super Ldef/amx;
.source "FileDownloadNotificationListener.java"


# instance fields
.field private final bAA:Ldef/aou;


# direct methods
.method public constructor <init>(Ldef/aou;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ldef/amx;-><init>()V

    if-eqz p1, :cond_0

    .line 35
    iput-object p1, p0, Ldef/aov;->bAA:Ldef/aou;

    return-void

    .line 34
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "helper must not be null!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public UV()Ldef/aou;
    .locals 1

    .line 39
    iget-object v0, p0, Ldef/aov;->bAA:Ldef/aou;

    return-object v0
.end method

.method protected a(Ldef/amm;II)V
    .locals 0

    .line 137
    invoke-virtual {p0, p1}, Ldef/aov;->l(Ldef/amm;)V

    .line 138
    invoke-virtual {p0, p1}, Ldef/aov;->n(Ldef/amm;)V

    return-void
.end method

.method protected a(Ldef/amm;Ljava/lang/Throwable;)V
    .locals 0

    .line 174
    invoke-virtual {p0, p1}, Ldef/aov;->m(Ldef/amm;)V

    return-void
.end method

.method protected a(Ldef/amm;Ljava/lang/Throwable;II)V
    .locals 0

    .line 154
    invoke-super {p0, p1, p2, p3, p4}, Ldef/amx;->a(Ldef/amm;Ljava/lang/Throwable;II)V

    .line 155
    invoke-virtual {p0, p1}, Ldef/aov;->n(Ldef/amm;)V

    return-void
.end method

.method protected a(Ldef/amm;Ldef/aot;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected b(Ldef/amm;)V
    .locals 0

    .line 143
    invoke-super {p0, p1}, Ldef/amx;->b(Ldef/amm;)V

    .line 144
    invoke-virtual {p0, p1}, Ldef/aov;->n(Ldef/amm;)V

    return-void
.end method

.method protected b(Ldef/amm;II)V
    .locals 0

    .line 149
    invoke-virtual {p0, p1, p2, p3}, Ldef/aov;->d(Ldef/amm;II)V

    return-void
.end method

.method protected c(Ldef/amm;)V
    .locals 0

    return-void
.end method

.method protected c(Ldef/amm;II)V
    .locals 0

    .line 169
    invoke-virtual {p0, p1}, Ldef/aov;->m(Ldef/amm;)V

    return-void
.end method

.method protected d(Ldef/amm;)V
    .locals 0

    .line 164
    invoke-virtual {p0, p1}, Ldef/aov;->m(Ldef/amm;)V

    return-void
.end method

.method public d(Ldef/amm;II)V
    .locals 1

    .line 95
    invoke-virtual {p0, p1}, Ldef/aov;->p(Ldef/amm;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 99
    :cond_0
    iget-object p2, p0, Ldef/aov;->bAA:Ldef/aou;

    invoke-interface {p1}, Ldef/amm;->getId()I

    move-result p3

    invoke-interface {p1}, Ldef/amm;->RH()I

    move-result v0

    .line 100
    invoke-interface {p1}, Ldef/amm;->RK()I

    move-result p1

    .line 99
    invoke-virtual {p2, p3, v0, p1}, Ldef/aou;->n(III)V

    return-void
.end method

.method protected e(Ldef/amm;)V
    .locals 0

    return-void
.end method

.method public iN(I)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 48
    :cond_0
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/amw;->hS(I)Ldef/amm$b;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 50
    invoke-interface {p1}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/aov;->l(Ldef/amm;)V

    :cond_1
    return-void
.end method

.method public l(Ldef/amm;)V
    .locals 1

    .line 55
    invoke-virtual {p0, p1}, Ldef/aov;->p(Ldef/amm;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 59
    :cond_0
    invoke-virtual {p0, p1}, Ldef/aov;->o(Ldef/amm;)Ldef/aot;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 62
    iget-object v0, p0, Ldef/aov;->bAA:Ldef/aou;

    invoke-virtual {v0, p1}, Ldef/aou;->a(Ldef/aot;)V

    :cond_1
    return-void
.end method

.method public m(Ldef/amm;)V
    .locals 3

    .line 72
    invoke-virtual {p0, p1}, Ldef/aov;->p(Ldef/amm;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 76
    :cond_0
    iget-object v0, p0, Ldef/aov;->bAA:Ldef/aou;

    invoke-interface {p1}, Ldef/amm;->getId()I

    move-result v1

    invoke-interface {p1}, Ldef/amm;->RN()B

    move-result v2

    invoke-virtual {v0, v1, v2}, Ldef/aou;->bf(II)V

    .line 78
    iget-object v0, p0, Ldef/aov;->bAA:Ldef/aou;

    .line 79
    invoke-interface {p1}, Ldef/amm;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/aou;->iM(I)Ldef/aot;

    move-result-object v0

    .line 80
    invoke-virtual {p0, p1, v0}, Ldef/aov;->a(Ldef/amm;Ldef/aot;)Z

    move-result p1

    if-nez p1, :cond_1

    if-eqz v0, :cond_1

    .line 81
    invoke-virtual {v0}, Ldef/aot;->cancel()V

    :cond_1
    return-void
.end method

.method public n(Ldef/amm;)V
    .locals 2

    .line 86
    invoke-virtual {p0, p1}, Ldef/aov;->p(Ldef/amm;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 90
    :cond_0
    iget-object v0, p0, Ldef/aov;->bAA:Ldef/aou;

    invoke-interface {p1}, Ldef/amm;->getId()I

    move-result v1

    invoke-interface {p1}, Ldef/amm;->RN()B

    move-result p1

    invoke-virtual {v0, v1, p1}, Ldef/aou;->bf(II)V

    return-void
.end method

.method protected abstract o(Ldef/amm;)Ldef/aot;
.end method

.method protected p(Ldef/amm;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
