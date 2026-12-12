.class public Ldef/clg;
.super Ljava/lang/Object;
.source "StaticMarkerBinder.java"

# interfaces
.implements Ldef/clk;


# static fields
.field public static final egd:Ldef/clg;


# instance fields
.field final ege:Ldef/ckj;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Ldef/clg;

    invoke-direct {v0}, Ldef/clg;-><init>()V

    sput-object v0, Ldef/clg;->egd:Ldef/clg;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ldef/ckr;

    invoke-direct {v0}, Ldef/ckr;-><init>()V

    iput-object v0, p0, Ldef/clg;->ege:Ldef/ckj;

    return-void
.end method

.method public static baX()Ldef/clg;
    .locals 1

    .line 59
    sget-object v0, Ldef/clg;->egd:Ldef/clg;

    return-object v0
.end method


# virtual methods
.method public baY()Ldef/ckj;
    .locals 1

    .line 67
    iget-object v0, p0, Ldef/clg;->ege:Ldef/ckj;

    return-object v0
.end method

.method public baZ()Ljava/lang/String;
    .locals 1

    .line 75
    const-class v0, Ldef/ckr;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
