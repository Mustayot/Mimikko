.class public Ldef/ceg;
.super Lorg/ahocorasick/interval/a;
.source "Emit.java"

# interfaces
.implements Lorg/ahocorasick/interval/c;


# instance fields
.field private final dxl:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1, p2}, Lorg/ahocorasick/interval/a;-><init>(II)V

    .line 12
    iput-object p3, p0, Ldef/ceg;->dxl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public aUL()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Ldef/ceg;->dxl:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lorg/ahocorasick/interval/a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/ceg;->dxl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
