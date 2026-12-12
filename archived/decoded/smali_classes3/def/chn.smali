.class Ldef/chn;
.super Ljava/lang/Object;
.source "SourceLocationImpl.java"

# interfaces
.implements Lorg/aspectj/lang/reflect/ab;


# instance fields
.field ebS:Ljava/lang/Class;

.field ebT:I

.field fA:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Class;Ljava/lang/String;I)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Ldef/chn;->ebS:Ljava/lang/Class;

    .line 26
    iput-object p2, p0, Ldef/chn;->fA:Ljava/lang/String;

    .line 27
    iput p3, p0, Ldef/chn;->ebT:I

    return-void
.end method


# virtual methods
.method public aEP()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public aWI()Ljava/lang/Class;
    .locals 1

    .line 30
    iget-object v0, p0, Ldef/chn;->ebS:Ljava/lang/Class;

    return-object v0
.end method

.method public aWJ()I
    .locals 1

    .line 32
    iget v0, p0, Ldef/chn;->ebT:I

    return v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Ldef/chn;->fA:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 36
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Ldef/chn;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Ldef/chn;->aWJ()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
