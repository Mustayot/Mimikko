.class Ldef/gz$1;
.super Ldef/gy;
.source "FocusedItemDecorator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/gz;-><init>(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ace:Ldef/gz;


# direct methods
.method constructor <init>(Ldef/gz;Landroid/view/View;)V
    .locals 0

    .line 35
    iput-object p1, p0, Ldef/gz$1;->ace:Ldef/gz;

    invoke-direct {p0, p2}, Ldef/gy;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public c(Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 3

    .line 39
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    invoke-virtual {p2, v0, v1, v2, p1}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method
