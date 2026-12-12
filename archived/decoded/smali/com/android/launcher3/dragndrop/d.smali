.class public Lcom/android/launcher3/dragndrop/d;
.super Ljava/lang/Object;
.source "DragOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/dragndrop/d$a;
    }
.end annotation


# instance fields
.field public VL:Z

.field public VM:Landroid/graphics/Point;

.field public VN:Lcom/android/launcher3/dragndrop/d$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lcom/android/launcher3/dragndrop/d;->VL:Z

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lcom/android/launcher3/dragndrop/d;->VM:Landroid/graphics/Point;

    .line 35
    iput-object v0, p0, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    return-void
.end method
