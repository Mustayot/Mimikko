.class public Lcom/android/launcher3/discovery/a;
.super Lcom/android/launcher3/e;
.source "AppDiscoveryAppInfo.java"


# instance fields
.field public final TN:Z

.field public final TP:Z

.field public final TQ:Z

.field public final TR:F

.field public final TT:J

.field public final TU:Ljava/lang/String;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field public final TV:Landroid/content/Intent;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field public final TW:Ljava/lang/String;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field public final yr:Landroid/content/Intent;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/launcher3/discovery/b;)V
    .locals 4

    .line 40
    invoke-direct {p0}, Lcom/android/launcher3/e;-><init>()V

    .line 41
    iget-boolean v0, p1, Lcom/android/launcher3/discovery/b;->TP:Z

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/android/launcher3/discovery/b;->yr:Landroid/content/Intent;

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lcom/android/launcher3/discovery/b;->TV:Landroid/content/Intent;

    :goto_0
    iput-object v0, p0, Lcom/android/launcher3/discovery/a;->intent:Landroid/content/Intent;

    .line 42
    iget-object v0, p1, Lcom/android/launcher3/discovery/b;->title:Ljava/lang/CharSequence;

    iput-object v0, p0, Lcom/android/launcher3/discovery/a;->title:Ljava/lang/CharSequence;

    .line 43
    iget-object v0, p1, Lcom/android/launcher3/discovery/b;->fC:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/android/launcher3/discovery/a;->zi:Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lcom/android/launcher3/discovery/a;->pt:I

    .line 45
    iput-boolean v0, p0, Lcom/android/launcher3/discovery/a;->zj:Z

    .line 46
    iget-boolean v0, p1, Lcom/android/launcher3/discovery/b;->TP:Z

    iput-boolean v0, p0, Lcom/android/launcher3/discovery/a;->TP:Z

    .line 47
    iget-boolean v0, p1, Lcom/android/launcher3/discovery/b;->TQ:Z

    iput-boolean v0, p0, Lcom/android/launcher3/discovery/a;->TQ:Z

    .line 48
    iget v0, p1, Lcom/android/launcher3/discovery/b;->TX:F

    iput v0, p0, Lcom/android/launcher3/discovery/a;->TR:F

    const/4 v0, 0x1

    .line 49
    iput-boolean v0, p0, Lcom/android/launcher3/discovery/a;->TN:Z

    .line 50
    iget-object v1, p1, Lcom/android/launcher3/discovery/b;->TU:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/android/launcher3/discovery/b;->TU:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string v1, ""

    :goto_1
    iput-object v1, p0, Lcom/android/launcher3/discovery/a;->TU:Ljava/lang/String;

    .line 51
    iget-object v1, p1, Lcom/android/launcher3/discovery/b;->TY:Ljava/lang/String;

    iput-object v1, p0, Lcom/android/launcher3/discovery/a;->TW:Ljava/lang/String;

    .line 52
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p1, Lcom/android/launcher3/discovery/b;->packageName:Ljava/lang/String;

    const-string v3, ""

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/launcher3/discovery/a;->componentName:Landroid/content/ComponentName;

    .line 53
    iget-object v1, p1, Lcom/android/launcher3/discovery/b;->TV:Landroid/content/Intent;

    iput-object v1, p0, Lcom/android/launcher3/discovery/a;->TV:Landroid/content/Intent;

    .line 54
    iget-object v1, p1, Lcom/android/launcher3/discovery/b;->yr:Landroid/content/Intent;

    iput-object v1, p0, Lcom/android/launcher3/discovery/a;->yr:Landroid/content/Intent;

    .line 55
    iget-wide v1, p1, Lcom/android/launcher3/discovery/b;->TT:J

    iput-wide v1, p0, Lcom/android/launcher3/discovery/a;->TT:J

    .line 56
    iput v0, p0, Lcom/android/launcher3/discovery/a;->ze:I

    return-void
.end method


# virtual methods
.method public gI()Lcom/android/launcher3/bb;
    .locals 2

    .line 61
    invoke-virtual {p0}, Lcom/android/launcher3/discovery/a;->pe()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    invoke-super {p0}, Lcom/android/launcher3/e;->gI()Lcom/android/launcher3/bb;

    move-result-object v0

    return-object v0

    .line 62
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "DnD is currently not supported for discovered store apps"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public pe()Z
    .locals 1

    .line 68
    iget-boolean v0, p0, Lcom/android/launcher3/discovery/a;->TP:Z

    return v0
.end method
