.class public Ldef/rh;
.super Ljava/lang/Object;
.source "ViewPropertyAnimationFactory.java"

# interfaces
.implements Ldef/rf;


# annotations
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
.field private final aJx:Ldef/ri$a;

.field private aJy:Ldef/ri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ri<",
            "TR;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/ri$a;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Ldef/rh;->aJx:Ldef/ri$a;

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

    .line 26
    sget-object v0, Lcom/bumptech/glide/load/DataSource;->MEMORY_CACHE:Lcom/bumptech/glide/load/DataSource;

    if-eq p1, v0, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 29
    :cond_0
    iget-object p1, p0, Ldef/rh;->aJy:Ldef/ri;

    if-nez p1, :cond_1

    .line 30
    new-instance p1, Ldef/ri;

    iget-object p2, p0, Ldef/rh;->aJx:Ldef/ri$a;

    invoke-direct {p1, p2}, Ldef/ri;-><init>(Ldef/ri$a;)V

    iput-object p1, p0, Ldef/rh;->aJy:Ldef/ri;

    .line 33
    :cond_1
    iget-object p1, p0, Ldef/rh;->aJy:Ldef/ri;

    return-object p1

    .line 27
    :cond_2
    :goto_0
    invoke-static {}, Ldef/rd;->BA()Ldef/re;

    move-result-object p1

    return-object p1
.end method
