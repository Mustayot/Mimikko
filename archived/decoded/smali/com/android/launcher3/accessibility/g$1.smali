.class Lcom/android/launcher3/accessibility/g$1;
.super Ljava/lang/Object;
.source "ShortcutMenuAccessibilityDelegate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/accessibility/g;->a(Landroid/view/View;Lcom/android/launcher3/aa;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mf:J

.field final synthetic NE:Lcom/android/launcher3/bb;

.field final synthetic NF:Lcom/android/launcher3/accessibility/g;

.field final synthetic No:[I


# direct methods
.method constructor <init>(Lcom/android/launcher3/accessibility/g;Lcom/android/launcher3/bb;J[I)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/android/launcher3/accessibility/g$1;->NF:Lcom/android/launcher3/accessibility/g;

    iput-object p2, p0, Lcom/android/launcher3/accessibility/g$1;->NE:Lcom/android/launcher3/bb;

    iput-wide p3, p0, Lcom/android/launcher3/accessibility/g$1;->Mf:J

    iput-object p5, p0, Lcom/android/launcher3/accessibility/g$1;->No:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 74
    iget-object v0, p0, Lcom/android/launcher3/accessibility/g$1;->NF:Lcom/android/launcher3/accessibility/g;

    iget-object v0, v0, Lcom/android/launcher3/accessibility/g;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/accessibility/g$1;->NE:Lcom/android/launcher3/bb;

    iget-wide v5, p0, Lcom/android/launcher3/accessibility/g$1;->Mf:J

    iget-object v0, p0, Lcom/android/launcher3/accessibility/g$1;->No:[I

    const/4 v3, 0x0

    aget v7, v0, v3

    iget-object v0, p0, Lcom/android/launcher3/accessibility/g$1;->No:[I

    const/4 v9, 0x1

    aget v8, v0, v9

    const-wide/16 v3, -0x64

    invoke-virtual/range {v1 .. v8}, Lcom/android/launcher3/model/j;->d(Lcom/android/launcher3/aa;JJII)V

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 78
    iget-object v1, p0, Lcom/android/launcher3/accessibility/g$1;->NE:Lcom/android/launcher3/bb;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    iget-object v1, p0, Lcom/android/launcher3/accessibility/g$1;->NF:Lcom/android/launcher3/accessibility/g;

    iget-object v1, v1, Lcom/android/launcher3/accessibility/g;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1, v0, v9}, Lcom/android/launcher3/Launcher;->a(Ljava/util/List;Z)V

    .line 80
    iget-object v0, p0, Lcom/android/launcher3/accessibility/g$1;->NF:Lcom/android/launcher3/accessibility/g;

    iget-object v0, v0, Lcom/android/launcher3/accessibility/g;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;)V

    .line 81
    iget-object v0, p0, Lcom/android/launcher3/accessibility/g$1;->NF:Lcom/android/launcher3/accessibility/g;

    sget v1, Lcom/android/launcher3/ba$q;->item_added_to_workspace:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/accessibility/g;->aH(I)V

    return-void
.end method
