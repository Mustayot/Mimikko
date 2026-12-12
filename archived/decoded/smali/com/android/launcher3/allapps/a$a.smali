.class public Lcom/android/launcher3/allapps/a$a;
.super Ljava/lang/Object;
.source "AllAppsBackgroundDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/allapps/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "a"
.end annotation


# instance fields
.field private NK:Landroid/graphics/drawable/Drawable;

.field private NM:F

.field private NN:F

.field private mAlpha:I

.field private mGravity:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFI)V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    invoke-static {p1, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/a$a;->NK:Landroid/graphics/drawable/Drawable;

    .line 58
    iput p3, p0, Lcom/android/launcher3/allapps/a$a;->NM:F

    .line 59
    iput p4, p0, Lcom/android/launcher3/allapps/a$a;->NN:F

    .line 60
    iput p5, p0, Lcom/android/launcher3/allapps/a$a;->mGravity:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/android/launcher3/allapps/a$a;->NK:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getAlpha()I
    .locals 1

    .line 69
    iget v0, p0, Lcom/android/launcher3/allapps/a$a;->mAlpha:I

    return v0
.end method

.method public getBounds()Landroid/graphics/Rect;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/android/launcher3/allapps/a$a;->NK:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/android/launcher3/allapps/a$a;->NK:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 65
    iput p1, p0, Lcom/android/launcher3/allapps/a$a;->mAlpha:I

    return-void
.end method

.method public updateBounds(Landroid/graphics/Rect;)V
    .locals 5

    .line 73
    iget-object v0, p0, Lcom/android/launcher3/allapps/a$a;->NK:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 74
    iget-object v1, p0, Lcom/android/launcher3/allapps/a$a;->NK:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 75
    iget v2, p1, Landroid/graphics/Rect;->left:I

    iget v3, p0, Lcom/android/launcher3/allapps/a$a;->NM:F

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    mul-float v3, v3, v4

    float-to-int v3, v3

    add-int/2addr v2, v3

    .line 76
    iget v3, p1, Landroid/graphics/Rect;->top:I

    iget v4, p0, Lcom/android/launcher3/allapps/a$a;->NN:F

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    mul-float v4, v4, p1

    float-to-int p1, v4

    add-int/2addr v3, p1

    .line 77
    iget p1, p0, Lcom/android/launcher3/allapps/a$a;->mGravity:I

    const/4 v4, 0x1

    and-int/2addr p1, v4

    if-ne p1, v4, :cond_0

    .line 78
    div-int/lit8 p1, v0, 0x2

    sub-int/2addr v2, p1

    .line 80
    :cond_0
    iget p1, p0, Lcom/android/launcher3/allapps/a$a;->mGravity:I

    const/16 v4, 0x10

    and-int/2addr p1, v4

    if-ne p1, v4, :cond_1

    .line 81
    div-int/lit8 p1, v1, 0x2

    sub-int/2addr v3, p1

    .line 83
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/allapps/a$a;->NK:Landroid/graphics/drawable/Drawable;

    add-int/2addr v0, v2

    add-int/2addr v1, v3

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void
.end method
