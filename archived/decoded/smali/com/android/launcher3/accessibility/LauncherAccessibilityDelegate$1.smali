.class Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;
.super Ljava/lang/Object;
.source "LauncherAccessibilityDelegate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Landroid/view/View;Lcom/android/launcher3/aa;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic CS:Lcom/android/launcher3/aa;

.field final synthetic Mf:J

.field final synthetic No:[I

.field final synthetic Np:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;


# direct methods
.method constructor <init>(Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;Lcom/android/launcher3/aa;J[I)V
    .locals 0

    .line 167
    iput-object p1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->Np:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    iput-object p2, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->CS:Lcom/android/launcher3/aa;

    iput-wide p3, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->Mf:J

    iput-object p5, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->No:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 171
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->CS:Lcom/android/launcher3/aa;

    instance-of v0, v0, Lcom/android/launcher3/e;

    if-eqz v0, :cond_0

    .line 172
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->CS:Lcom/android/launcher3/aa;

    check-cast v0, Lcom/android/launcher3/e;

    invoke-virtual {v0}, Lcom/android/launcher3/e;->gI()Lcom/android/launcher3/bb;

    move-result-object v0

    .line 173
    iget-object v1, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->Np:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    iget-object v1, v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v1

    const-wide/16 v3, -0x64

    iget-wide v5, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->Mf:J

    iget-object v2, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->No:[I

    const/4 v7, 0x0

    aget v7, v2, v7

    iget-object v2, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->No:[I

    const/4 v9, 0x1

    aget v8, v2, v9

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Lcom/android/launcher3/model/j;->d(Lcom/android/launcher3/aa;JJII)V

    .line 177
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 178
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->Np:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    iget-object v0, v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v1, v9}, Lcom/android/launcher3/Launcher;->a(Ljava/util/List;Z)V

    goto :goto_0

    .line 180
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->CS:Lcom/android/launcher3/aa;

    instance-of v0, v0, Lcom/android/launcher3/av;

    if-eqz v0, :cond_1

    .line 181
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->CS:Lcom/android/launcher3/aa;

    move-object v2, v0

    check-cast v2, Lcom/android/launcher3/av;

    .line 182
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->Np:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    iget-object v0, v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    .line 183
    iget-wide v3, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->Mf:J

    invoke-virtual {v0, v3, v4}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->ar(I)V

    .line 184
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->Np:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    iget-object v1, v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->pD:Lcom/android/launcher3/Launcher;

    const-wide/16 v3, -0x64

    iget-wide v5, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->Mf:J

    iget-object v7, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->No:[I

    iget v8, v2, Lcom/android/launcher3/av;->spanX:I

    iget v9, v2, Lcom/android/launcher3/av;->spanY:I

    invoke-virtual/range {v1 .. v9}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/av;JJ[III)V

    .line 187
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$1;->Np:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    sget v1, Lcom/android/launcher3/ba$q;->item_added_to_workspace:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->aH(I)V

    return-void
.end method
