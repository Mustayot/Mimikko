.class final Lcom/android/launcher3/dragndrop/f$1;
.super Ljava/lang/Object;
.source "FolderAdaptiveIcon.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/dragndrop/f;->a(Lcom/android/launcher3/Launcher;JLandroid/graphics/Point;)Lcom/android/launcher3/dragndrop/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/android/launcher3/dragndrop/f;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Jg:Lcom/android/launcher3/Launcher;

.field final synthetic Ka:Landroid/graphics/Bitmap;

.field final synthetic WJ:J

.field final synthetic WK:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;JLandroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/f$1;->Jg:Lcom/android/launcher3/Launcher;

    iput-wide p2, p0, Lcom/android/launcher3/dragndrop/f$1;->WJ:J

    iput-object p4, p0, Lcom/android/launcher3/dragndrop/f$1;->WK:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lcom/android/launcher3/dragndrop/f$1;->Ka:Landroid/graphics/Bitmap;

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

    .line 87
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/f$1;->pE()Lcom/android/launcher3/dragndrop/f;

    move-result-object v0

    return-object v0
.end method

.method public pE()Lcom/android/launcher3/dragndrop/f;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/f$1;->Jg:Lcom/android/launcher3/Launcher;

    iget-wide v1, p0, Lcom/android/launcher3/dragndrop/f$1;->WJ:J

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/Launcher;->q(J)Lcom/android/launcher3/folder/FolderIcon;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 91
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/f$1;->WK:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/f$1;->Ka:Landroid/graphics/Bitmap;

    invoke-static {v0, v1, v2}, Lcom/android/launcher3/dragndrop/f;->b(Lcom/android/launcher3/folder/FolderIcon;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Lcom/android/launcher3/dragndrop/f;

    move-result-object v0

    :goto_0
    return-object v0
.end method
