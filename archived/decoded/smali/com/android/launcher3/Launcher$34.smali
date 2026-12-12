.class Lcom/android/launcher3/Launcher$34;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->b(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic Bs:I

.field final synthetic Bt:Lcom/android/launcher3/util/PendingRequestArgs;

.field final synthetic Bu:Lcom/android/launcher3/CellLayout;

.field final synthetic val$resultCode:I


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;IILcom/android/launcher3/util/PendingRequestArgs;Lcom/android/launcher3/CellLayout;)V
    .locals 0

    .line 857
    iput-object p1, p0, Lcom/android/launcher3/Launcher$34;->AK:Lcom/android/launcher3/Launcher;

    iput p2, p0, Lcom/android/launcher3/Launcher$34;->val$resultCode:I

    iput p3, p0, Lcom/android/launcher3/Launcher$34;->Bs:I

    iput-object p4, p0, Lcom/android/launcher3/Launcher$34;->Bt:Lcom/android/launcher3/util/PendingRequestArgs;

    iput-object p5, p0, Lcom/android/launcher3/Launcher$34;->Bu:Lcom/android/launcher3/CellLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 860
    iget-object v0, p0, Lcom/android/launcher3/Launcher$34;->AK:Lcom/android/launcher3/Launcher;

    iget v1, p0, Lcom/android/launcher3/Launcher$34;->val$resultCode:I

    iget v2, p0, Lcom/android/launcher3/Launcher$34;->Bs:I

    iget-object v3, p0, Lcom/android/launcher3/Launcher$34;->Bt:Lcom/android/launcher3/util/PendingRequestArgs;

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/Launcher;->a(IILcom/android/launcher3/util/PendingRequestArgs;)V

    .line 861
    iget-object v0, p0, Lcom/android/launcher3/Launcher$34;->Bu:Lcom/android/launcher3/CellLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setDropPending(Z)V

    return-void
.end method
