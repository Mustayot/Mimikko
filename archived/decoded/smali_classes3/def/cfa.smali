.class public Ldef/cfa;
.super Ljava/lang/Object;
.source "DeclareParentsImpl.java"

# interfaces
.implements Lorg/aspectj/lang/reflect/i;


# instance fields
.field private dZW:Lorg/aspectj/lang/reflect/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/aspectj/lang/reflect/c<",
            "*>;"
        }
    .end annotation
.end field

.field private eac:Lorg/aspectj/lang/reflect/ac;

.field private ead:[Ljava/lang/reflect/Type;

.field private eae:Ljava/lang/String;

.field private eaf:Ljava/lang/String;

.field private eag:Z

.field private eah:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZLorg/aspectj/lang/reflect/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lorg/aspectj/lang/reflect/c<",
            "*>;)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Ldef/cfa;->eah:Z

    .line 40
    new-instance v0, Ldef/cfo;

    invoke-direct {v0, p1}, Ldef/cfo;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ldef/cfa;->eac:Lorg/aspectj/lang/reflect/ac;

    .line 41
    iput-boolean p3, p0, Ldef/cfa;->eag:Z

    .line 42
    iput-object p4, p0, Ldef/cfa;->dZW:Lorg/aspectj/lang/reflect/c;

    .line 43
    iput-object p2, p0, Ldef/cfa;->eae:Ljava/lang/String;

    .line 45
    :try_start_0
    invoke-interface {p4}, Lorg/aspectj/lang/reflect/c;->aVv()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/cfm;->n(Ljava/lang/String;Ljava/lang/Class;)[Ljava/lang/reflect/Type;

    move-result-object p1

    iput-object p1, p0, Ldef/cfa;->ead:[Ljava/lang/reflect/Type;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 p2, 0x1

    .line 47
    iput-boolean p2, p0, Ldef/cfa;->eah:Z

    .line 48
    invoke-virtual {p1}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/cfa;->eaf:Ljava/lang/String;

    :goto_0
    return-void
.end method


# virtual methods
.method public aVZ()Lorg/aspectj/lang/reflect/ac;
    .locals 1

    .line 63
    iget-object v0, p0, Ldef/cfa;->eac:Lorg/aspectj/lang/reflect/ac;

    return-object v0
.end method

.method public aVl()Z
    .locals 1

    .line 70
    iget-boolean v0, p0, Ldef/cfa;->eag:Z

    return v0
.end method

.method public aVp()Lorg/aspectj/lang/reflect/c;
    .locals 1

    .line 56
    iget-object v0, p0, Ldef/cfa;->dZW:Lorg/aspectj/lang/reflect/c;

    return-object v0
.end method

.method public aWa()Z
    .locals 1

    .line 77
    iget-boolean v0, p0, Ldef/cfa;->eag:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public aWb()[Ljava/lang/reflect/Type;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 84
    iget-boolean v0, p0, Ldef/cfa;->eah:Z

    if-nez v0, :cond_0

    .line 87
    iget-object v0, p0, Ldef/cfa;->ead:[Ljava/lang/reflect/Type;

    return-object v0

    .line 85
    :cond_0
    new-instance v0, Ljava/lang/ClassNotFoundException;

    iget-object v1, p0, Ldef/cfa;->eaf:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/ClassNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 91
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "declare parents : "

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 93
    invoke-virtual {p0}, Ldef/cfa;->aVZ()Lorg/aspectj/lang/reflect/ac;

    move-result-object v1

    invoke-interface {v1}, Lorg/aspectj/lang/reflect/ac;->aWi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 94
    invoke-virtual {p0}, Ldef/cfa;->aVl()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, " extends "

    goto :goto_0

    :cond_0
    const-string v1, " implements "

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 95
    iget-object v1, p0, Ldef/cfa;->eae:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 96
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
