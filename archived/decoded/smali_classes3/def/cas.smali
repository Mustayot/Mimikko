.class public Ldef/cas;
.super Ljava/lang/Object;
.source "ReflectionFactory.java"


# static fields
.field private static final dPG:Ljava/lang/String; = "kotlin.jvm.functions."


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/bzt;)Ljava/lang/String;
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 47
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getGenericInterfaces()[Ljava/lang/reflect/Type;

    move-result-object p1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "kotlin.jvm.functions."

    .line 48
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "kotlin.jvm.functions."

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public a(Ldef/bzn;)Lkotlin/reflect/f;
    .locals 0

    return-object p1
.end method

.method public a(Ldef/cab;)Lkotlin/reflect/h;
    .locals 0

    return-object p1
.end method

.method public a(Ldef/cad;)Lkotlin/reflect/i;
    .locals 0

    return-object p1
.end method

.method public a(Ldef/caf;)Lkotlin/reflect/j;
    .locals 0

    return-object p1
.end method

.method public a(Ldef/cak;)Lkotlin/reflect/l;
    .locals 0

    return-object p1
.end method

.method public a(Ldef/cam;)Lkotlin/reflect/m;
    .locals 0

    return-object p1
.end method

.method public a(Ldef/cao;)Lkotlin/reflect/n;
    .locals 0

    return-object p1
.end method

.method public aF(Ljava/lang/Class;)Lkotlin/reflect/c;
    .locals 1

    .line 26
    new-instance v0, Ldef/bzd;

    invoke-direct {v0, p1}, Ldef/bzd;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method

.method public aG(Ljava/lang/Class;)Lkotlin/reflect/c;
    .locals 1

    .line 38
    new-instance v0, Ldef/bzd;

    invoke-direct {v0, p1}, Ldef/bzd;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method

.method public k(Ljava/lang/Class;Ljava/lang/String;)Lkotlin/reflect/c;
    .locals 0

    .line 30
    new-instance p2, Ldef/bzd;

    invoke-direct {p2, p1}, Ldef/bzd;-><init>(Ljava/lang/Class;)V

    return-object p2
.end method

.method public l(Ljava/lang/Class;Ljava/lang/String;)Lkotlin/reflect/e;
    .locals 1

    .line 34
    new-instance v0, Ldef/cah;

    invoke-direct {v0, p1, p2}, Ldef/cah;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-object v0
.end method

.method public m(Ljava/lang/Class;Ljava/lang/String;)Lkotlin/reflect/c;
    .locals 0

    .line 42
    new-instance p2, Ldef/bzd;

    invoke-direct {p2, p1}, Ldef/bzd;-><init>(Ljava/lang/Class;)V

    return-object p2
.end method
