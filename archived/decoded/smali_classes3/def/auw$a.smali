.class public Ldef/auw$a;
.super Ljava/lang/Object;
.source "CompressorUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/auw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 421
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/auw$a;->context:Landroid/content/Context;

    return-void

    .line 419
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Context must not be null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public ZU()Ldef/auw;
    .locals 2

    .line 429
    iget-object v0, p0, Ldef/auw$a;->context:Landroid/content/Context;

    .line 431
    new-instance v1, Ldef/auw;

    invoke-direct {v1, v0}, Ldef/auw;-><init>(Landroid/content/Context;)V

    return-object v1
.end method
