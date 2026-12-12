.class Lcom/android/launcher3/Launcher$21;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->a(Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic Bh:I

.field final synthetic Bi:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;ILjava/lang/Runnable;)V
    .locals 0

    .line 3645
    iput-object p1, p0, Lcom/android/launcher3/Launcher$21;->AK:Lcom/android/launcher3/Launcher;

    iput p2, p0, Lcom/android/launcher3/Launcher$21;->Bh:I

    iput-object p3, p0, Lcom/android/launcher3/Launcher$21;->Bi:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 3647
    iget-object v0, p0, Lcom/android/launcher3/Launcher$21;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v0, :cond_0

    .line 3648
    iget-object v0, p0, Lcom/android/launcher3/Launcher$21;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget v1, p0, Lcom/android/launcher3/Launcher$21;->Bh:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->ar(I)V

    .line 3649
    iget-object v0, p0, Lcom/android/launcher3/Launcher$21;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Launcher$21;->Bi:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/Workspace;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
