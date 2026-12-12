.class Lcom/android/launcher3/bh$1;
.super Ljava/lang/Object;
.source "WidgetPreviewLoader.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/bh;->d(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic JN:Landroid/graphics/drawable/Drawable;

.field final synthetic JO:Lcom/android/launcher3/bh;


# direct methods
.method constructor <init>(Lcom/android/launcher3/bh;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 491
    iput-object p1, p0, Lcom/android/launcher3/bh$1;->JO:Lcom/android/launcher3/bh;

    iput-object p2, p0, Lcom/android/launcher3/bh$1;->JN:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 491
    invoke-virtual {p0}, Lcom/android/launcher3/bh$1;->mB()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public mB()Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 494
    iget-object v0, p0, Lcom/android/launcher3/bh$1;->JN:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method
