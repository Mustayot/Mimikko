.class public Ldef/car;
.super Ljava/lang/Object;
.source "Reflection.java"


# static fields
.field private static final dPD:Ldef/cas;

.field static final dPE:Ljava/lang/String; = " (Kotlin reflection is not available)"

.field private static final dPF:[Lkotlin/reflect/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "kotlin.reflect.jvm.internal.ReflectionFactoryImpl"

    .line 33
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 34
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/cas;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    nop

    :goto_0
    if-eqz v0, :cond_0

    goto :goto_1

    .line 41
    :cond_0
    new-instance v0, Ldef/cas;

    invoke-direct {v0}, Ldef/cas;-><init>()V

    :goto_1
    sput-object v0, Ldef/car;->dPD:Ldef/cas;

    const/4 v0, 0x0

    .line 46
    new-array v0, v0, [Lkotlin/reflect/c;

    sput-object v0, Ldef/car;->dPF:[Lkotlin/reflect/c;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/bzt;)Ljava/lang/String;
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 80
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0}, Ldef/cas;->a(Ldef/bzt;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/bzn;)Lkotlin/reflect/f;
    .locals 1

    .line 86
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0}, Ldef/cas;->a(Ldef/bzn;)Lkotlin/reflect/f;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/cab;)Lkotlin/reflect/h;
    .locals 1

    .line 96
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0}, Ldef/cas;->a(Ldef/cab;)Lkotlin/reflect/h;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/cad;)Lkotlin/reflect/i;
    .locals 1

    .line 104
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0}, Ldef/cas;->a(Ldef/cad;)Lkotlin/reflect/i;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/caf;)Lkotlin/reflect/j;
    .locals 1

    .line 112
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0}, Ldef/cas;->a(Ldef/caf;)Lkotlin/reflect/j;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/cak;)Lkotlin/reflect/l;
    .locals 1

    .line 92
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0}, Ldef/cas;->a(Ldef/cak;)Lkotlin/reflect/l;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/cam;)Lkotlin/reflect/m;
    .locals 1

    .line 100
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0}, Ldef/cas;->a(Ldef/cam;)Lkotlin/reflect/m;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/cao;)Lkotlin/reflect/n;
    .locals 1

    .line 108
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0}, Ldef/cas;->a(Ldef/cao;)Lkotlin/reflect/n;

    move-result-object p0

    return-object p0
.end method

.method public static aF(Ljava/lang/Class;)Lkotlin/reflect/c;
    .locals 1

    .line 49
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0}, Ldef/cas;->aF(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object p0

    return-object p0
.end method

.method public static aG(Ljava/lang/Class;)Lkotlin/reflect/c;
    .locals 1

    .line 61
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0}, Ldef/cas;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object p0

    return-object p0
.end method

.method public static c([Ljava/lang/Class;)[Lkotlin/reflect/c;
    .locals 4

    .line 69
    array-length v0, p0

    if-nez v0, :cond_0

    .line 70
    sget-object p0, Ldef/car;->dPF:[Lkotlin/reflect/c;

    return-object p0

    .line 71
    :cond_0
    new-array v1, v0, [Lkotlin/reflect/c;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 73
    aget-object v3, p0, v2

    invoke-static {v3}, Ldef/car;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static k(Ljava/lang/Class;Ljava/lang/String;)Lkotlin/reflect/c;
    .locals 1

    .line 53
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0, p1}, Ldef/cas;->k(Ljava/lang/Class;Ljava/lang/String;)Lkotlin/reflect/c;

    move-result-object p0

    return-object p0
.end method

.method public static l(Ljava/lang/Class;Ljava/lang/String;)Lkotlin/reflect/e;
    .locals 1

    .line 57
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0, p1}, Ldef/cas;->l(Ljava/lang/Class;Ljava/lang/String;)Lkotlin/reflect/e;

    move-result-object p0

    return-object p0
.end method

.method public static m(Ljava/lang/Class;Ljava/lang/String;)Lkotlin/reflect/c;
    .locals 1

    .line 65
    sget-object v0, Ldef/car;->dPD:Ldef/cas;

    invoke-virtual {v0, p0, p1}, Ldef/cas;->m(Ljava/lang/Class;Ljava/lang/String;)Lkotlin/reflect/c;

    move-result-object p0

    return-object p0
.end method
