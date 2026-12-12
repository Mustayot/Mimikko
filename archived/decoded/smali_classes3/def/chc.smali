.class Ldef/chc;
.super Ldef/chm;
.source "CatchClauseSignatureImpl.java"

# interfaces
.implements Lorg/aspectj/lang/reflect/e;


# instance fields
.field ebs:Ljava/lang/Class;

.field ebt:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)V
    .locals 2

    const-string v0, "catch"

    const/4 v1, 0x0

    .line 26
    invoke-direct {p0, v1, v0, p1}, Ldef/chm;-><init>(ILjava/lang/String;Ljava/lang/Class;)V

    .line 27
    iput-object p2, p0, Ldef/chc;->ebs:Ljava/lang/Class;

    .line 28
    iput-object p3, p0, Ldef/chc;->ebt:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Ldef/chm;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected a(Ldef/cho;)Ljava/lang/String;
    .locals 2

    .line 45
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "catch("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Ldef/chc;->aWB()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1, v1}, Ldef/cho;->aV(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public aWB()Ljava/lang/Class;
    .locals 1

    .line 36
    iget-object v0, p0, Ldef/chc;->ebs:Ljava/lang/Class;

    if-nez v0, :cond_0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Ldef/chm;->sO(I)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Ldef/chc;->ebs:Ljava/lang/Class;

    .line 37
    :cond_0
    iget-object v0, p0, Ldef/chc;->ebs:Ljava/lang/Class;

    return-object v0
.end method

.method public aWC()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Ldef/chc;->ebt:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ldef/chm;->sM(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/chc;->ebt:Ljava/lang/String;

    .line 41
    :cond_0
    iget-object v0, p0, Ldef/chc;->ebt:Ljava/lang/String;

    return-object v0
.end method
