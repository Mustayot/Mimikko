.class Lcom/android/launcher3/Launcher$17;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->a(ZILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic AY:Z

.field final synthetic AZ:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;ZLjava/lang/Runnable;)V
    .locals 0

    .line 3270
    iput-object p1, p0, Lcom/android/launcher3/Launcher$17;->AK:Lcom/android/launcher3/Launcher;

    iput-boolean p2, p0, Lcom/android/launcher3/Launcher$17;->AY:Z

    iput-object p3, p0, Lcom/android/launcher3/Launcher$17;->AZ:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 3273
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher$17;->AY:Z

    if-eqz v0, :cond_0

    .line 3279
    iget-object v0, p0, Lcom/android/launcher3/Launcher$17;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/launcher3/widget/WidgetsContainerView;->setVisibility(I)V

    .line 3280
    iget-object v0, p0, Lcom/android/launcher3/Launcher$17;->AK:Lcom/android/launcher3/Launcher;

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/android/launcher3/Launcher$17;->AZ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/Launcher;->a(ZLjava/lang/Runnable;)Z

    goto :goto_0

    .line 3282
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher$17;->AK:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jR()V

    .line 3284
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher$17;->AK:Lcom/android/launcher3/Launcher;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/android/launcher3/Launcher;->AA:Ljava/lang/Runnable;

    return-void
.end method
