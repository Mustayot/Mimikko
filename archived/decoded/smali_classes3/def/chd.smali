.class abstract Ldef/chd;
.super Ldef/chk;
.source "CodeSignatureImpl.java"

# interfaces
.implements Lorg/aspectj/lang/reflect/f;


# instance fields
.field eay:[Ljava/lang/String;

.field ebu:[Ljava/lang/Class;

.field ebv:[Ljava/lang/Class;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;[Ljava/lang/String;[Ljava/lang/Class;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Ldef/chk;-><init>(ILjava/lang/String;Ljava/lang/Class;)V

    .line 28
    iput-object p4, p0, Ldef/chd;->ebu:[Ljava/lang/Class;

    .line 29
    iput-object p5, p0, Ldef/chd;->eay:[Ljava/lang/String;

    .line 30
    iput-object p6, p0, Ldef/chd;->ebv:[Ljava/lang/Class;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Ldef/chk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public aWj()[Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Ldef/chd;->eay:[Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ldef/chm;->sP(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/chd;->eay:[Ljava/lang/String;

    .line 42
    :cond_0
    iget-object v0, p0, Ldef/chd;->eay:[Ljava/lang/String;

    return-object v0
.end method

.method public getExceptionTypes()[Ljava/lang/Class;
    .locals 1

    .line 45
    iget-object v0, p0, Ldef/chd;->ebv:[Ljava/lang/Class;

    if-nez v0, :cond_0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Ldef/chm;->sQ(I)[Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Ldef/chd;->ebv:[Ljava/lang/Class;

    .line 46
    :cond_0
    iget-object v0, p0, Ldef/chd;->ebv:[Ljava/lang/Class;

    return-object v0
.end method

.method public getParameterTypes()[Ljava/lang/Class;
    .locals 1

    .line 37
    iget-object v0, p0, Ldef/chd;->ebu:[Ljava/lang/Class;

    if-nez v0, :cond_0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Ldef/chm;->sQ(I)[Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Ldef/chd;->ebu:[Ljava/lang/Class;

    .line 38
    :cond_0
    iget-object v0, p0, Ldef/chd;->ebu:[Ljava/lang/Class;

    return-object v0
.end method
