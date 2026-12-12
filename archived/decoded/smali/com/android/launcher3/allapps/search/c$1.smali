.class Lcom/android/launcher3/allapps/search/c$1;
.super Landroid/view/ViewOutlineProvider;
.source "HeaderElevationController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/allapps/search/c;-><init>(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic QY:Lcom/android/launcher3/allapps/search/c;


# direct methods
.method constructor <init>(Lcom/android/launcher3/allapps/search/c;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/android/launcher3/allapps/search/c$1;->QY:Lcom/android/launcher3/allapps/search/c;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 4

    .line 40
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    neg-int v0, v0

    .line 41
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    neg-int v1, v1

    .line 45
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    sub-int/2addr v2, v0

    .line 46
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    .line 47
    iget-object v3, p0, Lcom/android/launcher3/allapps/search/c$1;->QY:Lcom/android/launcher3/allapps/search/c;

    invoke-static {v3}, Lcom/android/launcher3/allapps/search/c;->a(Lcom/android/launcher3/allapps/search/c;)F

    move-result v3

    float-to-int v3, v3

    sub-int/2addr v0, v3

    sub-int/2addr v1, v3

    add-int/2addr v2, v3

    .line 48
    invoke-virtual {p2, v0, v1, v2, p1}, Landroid/graphics/Outline;->setRect(IIII)V

    return-void
.end method
