.class public final Lkotlin/reflect/q;
.super Ljava/lang/Object;
.source "KType.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkotlin/reflect/q$a;
    }
.end annotation

.annotation build Lkotlin/ad;
    aMJ = "1.1"
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u0000 \u00152\u00020\u0001:\u0001\u0015B\u0019\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000c\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J!\u0010\r\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0011\u001a\u00020\u0012H\u00d6\u0001J\t\u0010\u0013\u001a\u00020\u0014H\u00d6\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00a8\u0006\u0016"
    }
    aMD = {
        "Lkotlin/reflect/KTypeProjection;",
        "",
        "variance",
        "Lkotlin/reflect/KVariance;",
        "type",
        "Lkotlin/reflect/KType;",
        "(Lkotlin/reflect/KVariance;Lkotlin/reflect/KType;)V",
        "getType",
        "()Lkotlin/reflect/KType;",
        "getVariance",
        "()Lkotlin/reflect/KVariance;",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "Companion",
        "kotlin-runtime"
    }
    k = 0x1
.end annotation


# static fields
.field private static final dQt:Lkotlin/reflect/q;
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final dQu:Lkotlin/reflect/q$a;


# instance fields
.field private final dQr:Lkotlin/reflect/KVariance;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private final dQs:Lkotlin/reflect/o;
    .annotation build Ldef/ckb;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lkotlin/reflect/q$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkotlin/reflect/q$a;-><init>(Ldef/bzf;)V

    sput-object v0, Lkotlin/reflect/q;->dQu:Lkotlin/reflect/q$a;

    .line 91
    new-instance v0, Lkotlin/reflect/q;

    invoke-direct {v0, v1, v1}, Lkotlin/reflect/q;-><init>(Lkotlin/reflect/KVariance;Lkotlin/reflect/o;)V

    sput-object v0, Lkotlin/reflect/q;->dQt:Lkotlin/reflect/q;

    return-void
.end method

.method public constructor <init>(Lkotlin/reflect/KVariance;Lkotlin/reflect/o;)V
    .locals 0
    .param p1    # Lkotlin/reflect/KVariance;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .param p2    # Lkotlin/reflect/o;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkotlin/reflect/q;->dQr:Lkotlin/reflect/KVariance;

    iput-object p2, p0, Lkotlin/reflect/q;->dQs:Lkotlin/reflect/o;

    return-void
.end method

.method public static synthetic a(Lkotlin/reflect/q;Lkotlin/reflect/KVariance;Lkotlin/reflect/o;ILjava/lang/Object;)Lkotlin/reflect/q;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lkotlin/reflect/q;->dQr:Lkotlin/reflect/KVariance;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lkotlin/reflect/q;->dQs:Lkotlin/reflect/o;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lkotlin/reflect/q;->a(Lkotlin/reflect/KVariance;Lkotlin/reflect/o;)Lkotlin/reflect/q;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic aQn()Lkotlin/reflect/q;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 74
    sget-object v0, Lkotlin/reflect/q;->dQt:Lkotlin/reflect/q;

    return-object v0
.end method


# virtual methods
.method public final a(Lkotlin/reflect/KVariance;Lkotlin/reflect/o;)Lkotlin/reflect/q;
    .locals 1
    .param p1    # Lkotlin/reflect/KVariance;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .param p2    # Lkotlin/reflect/o;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    new-instance v0, Lkotlin/reflect/q;

    invoke-direct {v0, p1, p2}, Lkotlin/reflect/q;-><init>(Lkotlin/reflect/KVariance;Lkotlin/reflect/o;)V

    return-object v0
.end method

.method public final aPX()Lkotlin/reflect/o;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 82
    iget-object v0, p0, Lkotlin/reflect/q;->dQs:Lkotlin/reflect/o;

    return-object v0
.end method

.method public final aQl()Lkotlin/reflect/KVariance;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 78
    iget-object v0, p0, Lkotlin/reflect/q;->dQr:Lkotlin/reflect/KVariance;

    return-object v0
.end method

.method public final aQo()Lkotlin/reflect/KVariance;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    iget-object v0, p0, Lkotlin/reflect/q;->dQr:Lkotlin/reflect/KVariance;

    return-object v0
.end method

.method public final aQp()Lkotlin/reflect/o;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    iget-object v0, p0, Lkotlin/reflect/q;->dQs:Lkotlin/reflect/o;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-eq p0, p1, :cond_1

    instance-of v0, p1, Lkotlin/reflect/q;

    if-eqz v0, :cond_0

    check-cast p1, Lkotlin/reflect/q;

    iget-object v0, p0, Lkotlin/reflect/q;->dQr:Lkotlin/reflect/KVariance;

    iget-object v1, p1, Lkotlin/reflect/q;->dQr:Lkotlin/reflect/KVariance;

    invoke-static {v0, v1}, Ldef/bzs;->n(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkotlin/reflect/q;->dQs:Lkotlin/reflect/o;

    iget-object p1, p1, Lkotlin/reflect/q;->dQs:Lkotlin/reflect/o;

    invoke-static {v0, p1}, Ldef/bzs;->n(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lkotlin/reflect/q;->dQr:Lkotlin/reflect/KVariance;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lkotlin/reflect/q;->dQs:Lkotlin/reflect/o;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_1
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "KTypeProjection(variance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lkotlin/reflect/q;->dQr:Lkotlin/reflect/KVariance;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lkotlin/reflect/q;->dQs:Lkotlin/reflect/o;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
