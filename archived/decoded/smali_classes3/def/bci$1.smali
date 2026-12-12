.class Ldef/bci$1;
.super Landroid/support/v4/util/LruCache;
.source "DefaultAlbumLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bci;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v4/util/LruCache<",
        "Ljava/lang/String;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic cEV:Ldef/bci;


# direct methods
.method constructor <init>(Ldef/bci;I)V
    .locals 0

    .line 118
    iput-object p1, p0, Ldef/bci$1;->cEV:Ldef/bci;

    invoke-direct {p0, p2}, Landroid/support/v4/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected c(Ljava/lang/String;Landroid/graphics/Bitmap;)I
    .locals 0

    .line 121
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getRowBytes()I

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    mul-int p1, p1, p2

    return p1
.end method

.method protected synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 118
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Ldef/bci$1;->c(Ljava/lang/String;Landroid/graphics/Bitmap;)I

    move-result p1

    return p1
.end method
