.class Lcom/android/launcher3/Workspace$10;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Lcom/android/launcher3/Workspace$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace$c;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final synthetic Mn:Lcom/android/launcher3/Workspace$c;

.field final synthetic Mo:[Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/Workspace$c;[Landroid/view/View;)V
    .locals 0

    .line 3999
    iput-object p1, p0, Lcom/android/launcher3/Workspace$10;->Mc:Lcom/android/launcher3/Workspace;

    iput-object p2, p0, Lcom/android/launcher3/Workspace$10;->Mn:Lcom/android/launcher3/Workspace$c;

    iput-object p3, p0, Lcom/android/launcher3/Workspace$10;->Mo:[Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 1

    .line 4002
    iget-object v0, p0, Lcom/android/launcher3/Workspace$10;->Mn:Lcom/android/launcher3/Workspace$c;

    invoke-interface {v0, p1, p2}, Lcom/android/launcher3/Workspace$c;->evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 4003
    iget-object p1, p0, Lcom/android/launcher3/Workspace$10;->Mo:[Landroid/view/View;

    aput-object p2, p1, v0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0
.end method
