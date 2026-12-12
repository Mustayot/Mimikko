.class public abstract Ldef/cak;
.super Ldef/caj;
.source "PropertyReference0.java"

# interfaces
.implements Lkotlin/reflect/l;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ldef/caj;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 30
    invoke-direct {p0, p1}, Ldef/caj;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected computeReflected()Lkotlin/reflect/b;
    .locals 1

    .line 35
    invoke-static {p0}, Ldef/car;->a(Ldef/cak;)Lkotlin/reflect/l;

    move-result-object v0

    return-object v0
.end method

.method public getDelegate()Ljava/lang/Object;
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 51
    invoke-virtual {p0}, Ldef/cak;->getReflected()Lkotlin/reflect/k;

    move-result-object v0

    check-cast v0, Lkotlin/reflect/l;

    invoke-interface {v0}, Lkotlin/reflect/l;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getGetter()Lkotlin/reflect/k$c;
    .locals 1

    .line 23
    invoke-virtual {p0}, Ldef/cak;->getGetter()Lkotlin/reflect/l$a;

    move-result-object v0

    return-object v0
.end method

.method public getGetter()Lkotlin/reflect/l$a;
    .locals 1

    .line 45
    invoke-virtual {p0}, Ldef/cak;->getReflected()Lkotlin/reflect/k;

    move-result-object v0

    check-cast v0, Lkotlin/reflect/l;

    invoke-interface {v0}, Lkotlin/reflect/l;->getGetter()Lkotlin/reflect/l$a;

    move-result-object v0

    return-object v0
.end method

.method public invoke()Ljava/lang/Object;
    .locals 1

    .line 40
    invoke-virtual {p0}, Ldef/cak;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
