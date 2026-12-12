.class public Ldef/rb;
.super Ljava/lang/Object;
.source "DrawableCrossFadeFactory.java"

# interfaces
.implements Ldef/rf;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/rb$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/rf<",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation


# instance fields
.field private final aJp:Z

.field private aJq:Ldef/rc;

.field private final duration:I


# direct methods
.method protected constructor <init>(IZ)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput p1, p0, Ldef/rb;->duration:I

    .line 25
    iput-boolean p2, p0, Ldef/rb;->aJp:Z

    return-void
.end method

.method private Bx()Ldef/re;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/re<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Ldef/rb;->aJq:Ldef/rc;

    if-nez v0, :cond_0

    .line 36
    new-instance v0, Ldef/rc;

    iget v1, p0, Ldef/rb;->duration:I

    iget-boolean v2, p0, Ldef/rb;->aJp:Z

    invoke-direct {v0, v1, v2}, Ldef/rc;-><init>(IZ)V

    iput-object v0, p0, Ldef/rb;->aJq:Ldef/rc;

    .line 38
    :cond_0
    iget-object v0, p0, Ldef/rb;->aJq:Ldef/rc;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/bumptech/glide/load/DataSource;Z)Ldef/re;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/DataSource;",
            "Z)",
            "Ldef/re<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation

    .line 30
    sget-object p2, Lcom/bumptech/glide/load/DataSource;->MEMORY_CACHE:Lcom/bumptech/glide/load/DataSource;

    if-ne p1, p2, :cond_0

    .line 31
    invoke-static {}, Ldef/rd;->BA()Ldef/re;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Ldef/rb;->Bx()Ldef/re;

    move-result-object p1

    :goto_0
    return-object p1
.end method
