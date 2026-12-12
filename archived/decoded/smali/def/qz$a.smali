.class final Ldef/qz$a;
.super Ljava/lang/Object;
.source "BitmapContainerTransitionFactory.java"

# interfaces
.implements Ldef/re;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/qz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/re<",
        "TR;>;"
    }
.end annotation


# instance fields
.field private final aJn:Ldef/re;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/re<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic aJo:Ldef/qz;


# direct methods
.method constructor <init>(Ldef/qz;Ldef/re;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/re<",
            "Landroid/graphics/drawable/Drawable;",
            ">;)V"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Ldef/qz$a;->aJo:Ldef/qz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p2, p0, Ldef/qz$a;->aJn:Ldef/re;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ldef/re$a;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;",
            "Ldef/re$a;",
            ")Z"
        }
    .end annotation

    .line 51
    invoke-interface {p2}, Ldef/re$a;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 52
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Ldef/qz$a;->aJo:Ldef/qz;

    invoke-virtual {v2, p1}, Ldef/qz;->U(Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 53
    iget-object p1, p0, Ldef/qz$a;->aJn:Ldef/re;

    invoke-interface {p1, v1, p2}, Ldef/re;->a(Ljava/lang/Object;Ldef/re$a;)Z

    move-result p1

    return p1
.end method
