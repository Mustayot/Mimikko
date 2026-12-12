.class public abstract Lcom/android/launcher3/popup/b;
.super Lcom/android/launcher3/aa;
.source "SystemShortcut.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/popup/b$a;,
        Lcom/android/launcher3/popup/b$b;
    }
.end annotation


# instance fields
.field private final ait:I

.field private final mIconResId:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/android/launcher3/aa;-><init>()V

    .line 36
    iput p1, p0, Lcom/android/launcher3/popup/b;->mIconResId:I

    .line 37
    iput p2, p0, Lcom/android/launcher3/popup/b;->ait:I

    return-void
.end method


# virtual methods
.method public aF(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 42
    iget v0, p0, Lcom/android/launcher3/popup/b;->mIconResId:I

    invoke-static {p1, v0}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 44
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_0
    return-object p1
.end method

.method public aG(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 50
    iget v0, p0, Lcom/android/launcher3/popup/b;->ait:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public abstract b(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)Landroid/view/View$OnClickListener;
.end method
