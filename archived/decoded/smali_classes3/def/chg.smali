.class public Ldef/chg;
.super Ldef/chk;
.source "FieldSignatureImpl.java"

# interfaces
.implements Lorg/aspectj/lang/reflect/l;


# instance fields
.field private aUl:Ljava/lang/reflect/Field;

.field ebC:Ljava/lang/Class;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Ldef/chk;-><init>(ILjava/lang/String;Ljava/lang/Class;)V

    .line 29
    iput-object p4, p0, Ldef/chg;->ebC:Ljava/lang/Class;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Ldef/chk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected a(Ldef/cho;)Ljava/lang/String;
    .locals 3

    .line 42
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 43
    invoke-virtual {p0}, Ldef/chm;->getModifiers()I

    move-result v1

    invoke-virtual {p1, v1}, Ldef/cho;->sR(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 44
    iget-boolean v1, p1, Ldef/cho;->ebV:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ldef/chg;->aWE()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1, v1}, Ldef/cho;->aV(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 45
    :cond_0
    iget-boolean v1, p1, Ldef/cho;->ebV:Z

    if-eqz v1, :cond_1

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 46
    :cond_1
    invoke-virtual {p0}, Ldef/chm;->aWs()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0}, Ldef/chm;->aWt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ldef/cho;->n(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "."

    .line 47
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 48
    invoke-virtual {p0}, Ldef/chm;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 49
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public aWE()Ljava/lang/Class;
    .locals 1

    .line 37
    iget-object v0, p0, Ldef/chg;->ebC:Ljava/lang/Class;

    if-nez v0, :cond_0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Ldef/chm;->sO(I)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Ldef/chg;->ebC:Ljava/lang/Class;

    .line 38
    :cond_0
    iget-object v0, p0, Ldef/chg;->ebC:Ljava/lang/Class;

    return-object v0
.end method

.method public aWF()Ljava/lang/reflect/Field;
    .locals 2

    .line 56
    iget-object v0, p0, Ldef/chg;->aUl:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    .line 58
    :try_start_0
    invoke-virtual {p0}, Ldef/chm;->aWs()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Ldef/chm;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Ldef/chg;->aUl:Ljava/lang/reflect/Field;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    :catch_0
    :cond_0
    iget-object v0, p0, Ldef/chg;->aUl:Ljava/lang/reflect/Field;

    return-object v0
.end method
