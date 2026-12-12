.class public Ldef/bzn;
.super Ldef/byz;
.source "FunctionReference.java"

# interfaces
.implements Ldef/bzl;
.implements Lkotlin/reflect/f;


# instance fields
.field private final arity:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ldef/byz;-><init>()V

    .line 27
    iput p1, p0, Ldef/bzn;->arity:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/Object;)V
    .locals 0
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 32
    invoke-direct {p0, p2}, Ldef/byz;-><init>(Ljava/lang/Object;)V

    .line 33
    iput p1, p0, Ldef/bzn;->arity:I

    return-void
.end method


# virtual methods
.method protected computeReflected()Lkotlin/reflect/b;
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 50
    invoke-static {p0}, Ldef/car;->a(Ldef/bzn;)Lkotlin/reflect/f;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 86
    :cond_0
    instance-of v1, p1, Ldef/bzn;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 87
    check-cast p1, Ldef/bzn;

    .line 89
    invoke-virtual {p0}, Ldef/bzn;->getOwner()Lkotlin/reflect/e;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Ldef/bzn;->getOwner()Lkotlin/reflect/e;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ldef/bzn;->getOwner()Lkotlin/reflect/e;

    move-result-object v1

    invoke-virtual {p1}, Ldef/bzn;->getOwner()Lkotlin/reflect/e;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :goto_0
    invoke-virtual {p0}, Ldef/bzn;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ldef/bzn;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Ldef/bzn;->getSignature()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ldef/bzn;->getSignature()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Ldef/bzn;->getBoundReceiver()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1}, Ldef/bzn;->getBoundReceiver()Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ldef/bzs;->n(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    return v0

    .line 94
    :cond_3
    instance-of v0, p1, Lkotlin/reflect/f;

    if-eqz v0, :cond_4

    .line 95
    invoke-virtual {p0}, Ldef/bzn;->compute()Lkotlin/reflect/b;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_4
    return v2
.end method

.method public getArity()I
    .locals 1

    .line 38
    iget v0, p0, Ldef/bzn;->arity:I

    return v0
.end method

.method protected bridge synthetic getReflected()Lkotlin/reflect/b;
    .locals 1

    .line 23
    invoke-virtual {p0}, Ldef/bzn;->getReflected()Lkotlin/reflect/f;

    move-result-object v0

    return-object v0
.end method

.method protected getReflected()Lkotlin/reflect/f;
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 44
    invoke-super {p0}, Ldef/byz;->getReflected()Lkotlin/reflect/b;

    move-result-object v0

    check-cast v0, Lkotlin/reflect/f;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 102
    invoke-virtual {p0}, Ldef/bzn;->getOwner()Lkotlin/reflect/e;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ldef/bzn;->getOwner()Lkotlin/reflect/e;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    :goto_0
    invoke-virtual {p0}, Ldef/bzn;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Ldef/bzn;->getSignature()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public isExternal()Z
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 62
    invoke-virtual {p0}, Ldef/bzn;->getReflected()Lkotlin/reflect/f;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/f;->isExternal()Z

    move-result v0

    return v0
.end method

.method public isInfix()Z
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 74
    invoke-virtual {p0}, Ldef/bzn;->getReflected()Lkotlin/reflect/f;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/f;->isInfix()Z

    move-result v0

    return v0
.end method

.method public isInline()Z
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 56
    invoke-virtual {p0}, Ldef/bzn;->getReflected()Lkotlin/reflect/f;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/f;->isInline()Z

    move-result v0

    return v0
.end method

.method public isOperator()Z
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 68
    invoke-virtual {p0}, Ldef/bzn;->getReflected()Lkotlin/reflect/f;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/f;->isOperator()Z

    move-result v0

    return v0
.end method

.method public isSuspend()Z
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 80
    invoke-virtual {p0}, Ldef/bzn;->getReflected()Lkotlin/reflect/f;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/f;->isSuspend()Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 107
    invoke-virtual {p0}, Ldef/bzn;->compute()Lkotlin/reflect/b;

    move-result-object v0

    if-eq v0, p0, :cond_0

    .line 109
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "<init>"

    .line 113
    invoke-virtual {p0}, Ldef/bzn;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "constructor (Kotlin reflection is not available)"

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "function "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/bzn;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (Kotlin reflection is not available)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
