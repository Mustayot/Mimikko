.class Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$4;
.super Ljava/lang/Object;
.source "MimikkoLauncher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Bh:I

.field final synthetic Bi:Ljava/lang/Runnable;

.field final synthetic ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;ILjava/lang/Runnable;)V
    .locals 0

    .line 531
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$4;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$4;->Bh:I

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$4;->Bi:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 534
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$4;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Lcom/android/launcher3/Workspace;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 535
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$4;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->b(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Lcom/android/launcher3/Workspace;

    move-result-object v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$4;->Bh:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->ar(I)V

    .line 536
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$4;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->c(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Lcom/android/launcher3/Workspace;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$4;->Bi:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/Workspace;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
