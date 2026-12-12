.class public Ldef/ax;
.super Ljava/lang/Object;
.source "FontAssetManager.java"


# instance fields
.field private final hT:Ldef/bh;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bh<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final hU:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ldef/bh<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field private final hV:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field private final hW:Landroid/content/res/AssetManager;

.field private hX:Lcom/airbnb/lottie/c;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private hY:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable$Callback;Lcom/airbnb/lottie/c;)V
    .locals 1
    .param p2    # Lcom/airbnb/lottie/c;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ldef/bh;

    invoke-direct {v0}, Ldef/bh;-><init>()V

    iput-object v0, p0, Ldef/ax;->hT:Ldef/bh;

    .line 21
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldef/ax;->hU:Ljava/util/Map;

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldef/ax;->hV:Ljava/util/Map;

    const-string v0, ".ttf"

    .line 26
    iput-object v0, p0, Ldef/ax;->hY:Ljava/lang/String;

    .line 29
    iput-object p2, p0, Ldef/ax;->hX:Lcom/airbnb/lottie/c;

    .line 30
    instance-of p2, p1, Landroid/view/View;

    if-nez p2, :cond_0

    const-string p1, "LOTTIE"

    const-string p2, "LottieDrawable must be inside of a view for images to work."

    .line 31
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 32
    iput-object p1, p0, Ldef/ax;->hW:Landroid/content/res/AssetManager;

    return-void

    .line 36
    :cond_0
    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    iput-object p1, p0, Ldef/ax;->hW:Landroid/content/res/AssetManager;

    return-void
.end method

.method private a(Landroid/graphics/Typeface;Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 2

    const-string v0, "Italic"

    .line 95
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "Bold"

    .line 96
    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    const/4 p2, 0x3

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    const/4 p2, 0x2

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    const/4 p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    .line 105
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Typeface;->getStyle()I

    move-result v0

    if-ne v0, p2, :cond_3

    return-object p1

    .line 109
    :cond_3
    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method

.method private z(Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 2

    .line 67
    iget-object v0, p0, Ldef/ax;->hV:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Typeface;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 73
    iget-object v1, p0, Ldef/ax;->hX:Lcom/airbnb/lottie/c;

    if-eqz v1, :cond_1

    .line 74
    iget-object v0, p0, Ldef/ax;->hX:Lcom/airbnb/lottie/c;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/c;->l(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    .line 77
    :cond_1
    iget-object v1, p0, Ldef/ax;->hX:Lcom/airbnb/lottie/c;

    if-eqz v1, :cond_2

    if-nez v0, :cond_2

    .line 78
    iget-object v1, p0, Ldef/ax;->hX:Lcom/airbnb/lottie/c;

    invoke-virtual {v1, p1}, Lcom/airbnb/lottie/c;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 80
    iget-object v0, p0, Ldef/ax;->hW:Landroid/content/res/AssetManager;

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    :cond_2
    if-nez v0, :cond_3

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fonts/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/ax;->hY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 86
    iget-object v1, p0, Ldef/ax;->hW:Landroid/content/res/AssetManager;

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    .line 89
    :cond_3
    iget-object v1, p0, Ldef/ax;->hV:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/c;)V
    .locals 0
    .param p1    # Lcom/airbnb/lottie/c;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 40
    iput-object p1, p0, Ldef/ax;->hX:Lcom/airbnb/lottie/c;

    return-void
.end method

.method public j(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 2

    .line 55
    iget-object v0, p0, Ldef/ax;->hT:Ldef/bh;

    invoke-virtual {v0, p1, p2}, Ldef/bh;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 56
    iget-object v0, p0, Ldef/ax;->hU:Ljava/util/Map;

    iget-object v1, p0, Ldef/ax;->hT:Ldef/bh;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Typeface;

    if-eqz v0, :cond_0

    return-object v0

    .line 60
    :cond_0
    invoke-direct {p0, p1}, Ldef/ax;->z(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    .line 61
    invoke-direct {p0, p1, p2}, Ldef/ax;->a(Landroid/graphics/Typeface;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    .line 62
    iget-object p2, p0, Ldef/ax;->hU:Ljava/util/Map;

    iget-object v0, p0, Ldef/ax;->hT:Ldef/bh;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public y(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Ldef/ax;->hY:Ljava/lang/String;

    return-void
.end method
