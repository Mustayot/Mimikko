.class public Ldef/cgp;
.super Ljava/lang/Object;
.source "CFlowCounter.java"


# static fields
.field private static ebh:Ldef/cgx;


# instance fields
.field private ebi:Ldef/cgu;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 29
    invoke-static {}, Ldef/cgp;->aWS()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    sget-object v0, Ldef/cgp;->ebh:Ldef/cgx;

    invoke-interface {v0}, Ldef/cgx;->aXe()Ldef/cgu;

    move-result-object v0

    iput-object v0, p0, Ldef/cgp;->ebi:Ldef/cgu;

    return-void
.end method

.method private static aU(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 76
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object p1
.end method

.method private static aWQ()Ldef/cgx;
    .locals 1

    .line 52
    new-instance v0, Ldef/cgy;

    invoke-direct {v0}, Ldef/cgy;-><init>()V

    return-object v0
.end method

.method private static aWR()Ldef/cgx;
    .locals 1

    .line 53
    new-instance v0, Ldef/cgz;

    invoke-direct {v0}, Ldef/cgz;-><init>()V

    return-object v0
.end method

.method private static aWS()V
    .locals 4

    const-string v0, "aspectj.runtime.cflowstack.usethreadlocal"

    const-string v1, "unspecified"

    .line 56
    invoke-static {v0, v1}, Ldef/cgp;->aU(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "unspecified"

    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    const-string v0, "java.class.version"

    const-string v1, "0.0"

    .line 59
    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "46.0"

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_2

    :cond_0
    :goto_0
    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const-string v1, "yes"

    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz v2, :cond_3

    .line 67
    invoke-static {}, Ldef/cgp;->aWQ()Ldef/cgx;

    move-result-object v0

    sput-object v0, Ldef/cgp;->ebh:Ldef/cgx;

    goto :goto_2

    .line 69
    :cond_3
    invoke-static {}, Ldef/cgp;->aWR()Ldef/cgx;

    move-result-object v0

    sput-object v0, Ldef/cgp;->ebh:Ldef/cgx;

    :goto_2
    return-void
.end method

.method public static aWT()Ljava/lang/String;
    .locals 1

    .line 85
    sget-object v0, Ldef/cgp;->ebh:Ldef/cgx;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public aWO()V
    .locals 1

    .line 37
    iget-object v0, p0, Ldef/cgp;->ebi:Ldef/cgu;

    invoke-interface {v0}, Ldef/cgu;->aWO()V

    return-void
.end method

.method public aWP()V
    .locals 1

    .line 41
    iget-object v0, p0, Ldef/cgp;->ebi:Ldef/cgu;

    invoke-interface {v0}, Ldef/cgu;->aWP()V

    .line 42
    iget-object v0, p0, Ldef/cgp;->ebi:Ldef/cgu;

    invoke-interface {v0}, Ldef/cgu;->aWZ()Z

    move-result v0

    if-nez v0, :cond_0

    .line 43
    iget-object v0, p0, Ldef/cgp;->ebi:Ldef/cgu;

    invoke-interface {v0}, Ldef/cgu;->aXa()V

    :cond_0
    return-void
.end method

.method public isValid()Z
    .locals 1

    .line 48
    iget-object v0, p0, Ldef/cgp;->ebi:Ldef/cgu;

    invoke-interface {v0}, Ldef/cgu;->aWZ()Z

    move-result v0

    return v0
.end method
