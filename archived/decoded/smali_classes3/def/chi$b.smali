.class Ldef/chi$b;
.super Ljava/lang/Object;
.source "JoinPointImpl.java"

# interfaces
.implements Ldef/cfr$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/chi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field ebH:Ljava/lang/String;

.field ebI:Ldef/cfu;

.field ebJ:Lorg/aspectj/lang/reflect/ab;

.field private id:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ldef/cfu;Lorg/aspectj/lang/reflect/ab;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p2, p0, Ldef/chi$b;->ebH:Ljava/lang/String;

    .line 31
    iput-object p3, p0, Ldef/chi$b;->ebI:Ldef/cfu;

    .line 32
    iput-object p4, p0, Ldef/chi$b;->ebJ:Lorg/aspectj/lang/reflect/ab;

    .line 33
    iput p1, p0, Ldef/chi$b;->id:I

    return-void
.end method


# virtual methods
.method public final aWk()Ljava/lang/String;
    .locals 1

    .line 70
    sget-object v0, Ldef/cho;->ecf:Ldef/cho;

    invoke-virtual {p0, v0}, Ldef/chi$b;->b(Ldef/cho;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public aWn()Ldef/cfu;
    .locals 1

    .line 45
    iget-object v0, p0, Ldef/chi$b;->ebI:Ldef/cfu;

    return-object v0
.end method

.method public aWo()Lorg/aspectj/lang/reflect/ab;
    .locals 1

    .line 49
    iget-object v0, p0, Ldef/chi$b;->ebJ:Lorg/aspectj/lang/reflect/ab;

    return-object v0
.end method

.method public aWp()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Ldef/chi$b;->ebH:Ljava/lang/String;

    return-object v0
.end method

.method b(Ldef/cho;)Ljava/lang/String;
    .locals 2

    .line 53
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 54
    invoke-virtual {p0}, Ldef/chi$b;->aWp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ldef/cho;->ps(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "("

    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 56
    invoke-virtual {p0}, Ldef/chi$b;->aWn()Ldef/cfu;

    move-result-object v1

    check-cast v1, Ldef/chm;

    invoke-virtual {v1, p1}, Ldef/chm;->b(Ldef/cho;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, ")"

    .line 57
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 37
    iget v0, p0, Ldef/chi$b;->id:I

    return v0
.end method

.method public final toShortString()Ljava/lang/String;
    .locals 1

    .line 66
    sget-object v0, Ldef/cho;->ecd:Ldef/cho;

    invoke-virtual {p0, v0}, Ldef/chi$b;->b(Ldef/cho;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 62
    sget-object v0, Ldef/cho;->ece:Ldef/cho;

    invoke-virtual {p0, v0}, Ldef/chi$b;->b(Ldef/cho;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
