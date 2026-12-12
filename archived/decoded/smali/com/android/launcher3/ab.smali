.class public abstract Lcom/android/launcher3/ab;
.super Lcom/android/launcher3/aa;
.source "ItemInfoWithIcon.java"


# instance fields
.field public zi:Landroid/graphics/Bitmap;

.field public zj:Z


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/android/launcher3/aa;-><init>()V

    return-void
.end method

.method protected constructor <init>(Lcom/android/launcher3/ab;)V
    .locals 1

    .line 39
    invoke-direct {p0, p1}, Lcom/android/launcher3/aa;-><init>(Lcom/android/launcher3/aa;)V

    .line 40
    iget-object v0, p1, Lcom/android/launcher3/ab;->zi:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/android/launcher3/ab;->zi:Landroid/graphics/Bitmap;

    .line 41
    iget-boolean p1, p1, Lcom/android/launcher3/ab;->zj:Z

    iput-boolean p1, p0, Lcom/android/launcher3/ab;->zj:Z

    return-void
.end method
