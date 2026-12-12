.class final Ldef/l$a;
.super Ljava/lang/Object;
.source "BaseStrokeContent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# instance fields
.field private final gD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/x;",
            ">;"
        }
    .end annotation
.end field

.field private final gE:Ldef/ad;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ldef/ad;)V
    .locals 1
    .param p1    # Ldef/ad;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 329
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 326
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/l$a;->gD:Ljava/util/List;

    .line 330
    iput-object p1, p0, Ldef/l$a;->gE:Ldef/ad;

    return-void
.end method

.method synthetic constructor <init>(Ldef/ad;Ldef/l$1;)V
    .locals 0

    .line 325
    invoke-direct {p0, p1}, Ldef/l$a;-><init>(Ldef/ad;)V

    return-void
.end method

.method static synthetic a(Ldef/l$a;)Ljava/util/List;
    .locals 0

    .line 325
    iget-object p0, p0, Ldef/l$a;->gD:Ljava/util/List;

    return-object p0
.end method

.method static synthetic b(Ldef/l$a;)Ldef/ad;
    .locals 0

    .line 325
    iget-object p0, p0, Ldef/l$a;->gE:Ldef/ad;

    return-object p0
.end method
