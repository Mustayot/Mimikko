.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;
.super Ljava/lang/Object;
.source "ImageManager.java"

# interfaces
.implements Ldef/bie;


# static fields
.field private static cWA:Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private cWB:Ldef/bid;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->TAG:Ljava/lang/String;

    .line 23
    invoke-static {}, Ldef/bid;->auF()Ldef/bid;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    return-void
.end method

.method public static auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;
    .locals 2

    .line 27
    sget-object v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWA:Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    if-nez v0, :cond_1

    .line 28
    const-class v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    monitor-enter v0

    .line 29
    :try_start_0
    sget-object v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWA:Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    if-nez v1, :cond_0

    .line 30
    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;-><init>()V

    sput-object v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWA:Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    .line 32
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 34
    :cond_1
    :goto_0
    sget-object v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWA:Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    invoke-virtual {v0, p1, p2, p3}, Ldef/bid;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldef/bid;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V
    .locals 6

    .line 54
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Ldef/bid;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V

    return-void
.end method

.method public ae(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    invoke-virtual {v0, p1, p2}, Ldef/bid;->ae(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public af(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    invoke-virtual {v0, p1, p2}, Ldef/bid;->af(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    invoke-virtual {v0, p1, p2, p3}, Ldef/bid;->b(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V
    .locals 6

    .line 59
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Ldef/bid;->b(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V

    return-void
.end method

.method public c(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    invoke-virtual {v0, p1, p2, p3}, Ldef/bid;->c(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method public c(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V
    .locals 6

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Ldef/bid;->c(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V

    return-void
.end method

.method public d(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    invoke-virtual {v0, p1, p2, p3}, Ldef/bid;->d(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method public gw(Landroid/content/Context;)V
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    invoke-virtual {v0, p1}, Ldef/bid;->gw(Landroid/content/Context;)V

    return-void
.end method

.method public gx(Landroid/content/Context;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    invoke-virtual {v0, p1}, Ldef/bid;->gx(Landroid/content/Context;)V

    return-void
.end method

.method public gy(Landroid/content/Context;)V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->cWB:Ldef/bid;

    invoke-virtual {v0, p1}, Ldef/bid;->gy(Landroid/content/Context;)V

    return-void
.end method
