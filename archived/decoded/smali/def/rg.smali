.class public Ldef/rg;
.super Ljava/lang/Object;
.source "ViewAnimationFactory.java"

# interfaces
.implements Ldef/rf;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/rg$b;,
        Ldef/rg$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/rf<",
        "TR;>;"
    }
.end annotation


# instance fields
.field private aJn:Ldef/re;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/re<",
            "TR;>;"
        }
    .end annotation
.end field

.field private final aJv:Ldef/rj$a;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 24
    new-instance v0, Ldef/rg$b;

    invoke-direct {v0, p1}, Ldef/rg$b;-><init>(I)V

    invoke-direct {p0, v0}, Ldef/rg;-><init>(Ldef/rj$a;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/animation/Animation;)V
    .locals 1

    .line 20
    new-instance v0, Ldef/rg$a;

    invoke-direct {v0, p1}, Ldef/rg$a;-><init>(Landroid/view/animation/Animation;)V

    invoke-direct {p0, v0}, Ldef/rg;-><init>(Ldef/rj$a;)V

    return-void
.end method

.method constructor <init>(Ldef/rj$a;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Ldef/rg;->aJv:Ldef/rj$a;

    return-void
.end method


# virtual methods
.method public a(Lcom/bumptech/glide/load/DataSource;Z)Ldef/re;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/DataSource;",
            "Z)",
            "Ldef/re<",
            "TR;>;"
        }
    .end annotation

    .line 42
    sget-object v0, Lcom/bumptech/glide/load/DataSource;->MEMORY_CACHE:Lcom/bumptech/glide/load/DataSource;

    if-eq p1, v0, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 46
    :cond_0
    iget-object p1, p0, Ldef/rg;->aJn:Ldef/re;

    if-nez p1, :cond_1

    .line 47
    new-instance p1, Ldef/rj;

    iget-object p2, p0, Ldef/rg;->aJv:Ldef/rj$a;

    invoke-direct {p1, p2}, Ldef/rj;-><init>(Ldef/rj$a;)V

    iput-object p1, p0, Ldef/rg;->aJn:Ldef/re;

    .line 50
    :cond_1
    iget-object p1, p0, Ldef/rg;->aJn:Ldef/re;

    return-object p1

    .line 43
    :cond_2
    :goto_0
    invoke-static {}, Ldef/rd;->BA()Ldef/re;

    move-result-object p1

    return-object p1
.end method
