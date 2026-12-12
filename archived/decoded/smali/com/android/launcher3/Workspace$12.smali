.class Lcom/android/launcher3/Workspace$12;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Lcom/android/launcher3/Workspace$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->h(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final synthetic Mp:Ljava/util/HashSet;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;Ljava/util/HashSet;)V
    .locals 0

    .line 4136
    iput-object p1, p0, Lcom/android/launcher3/Workspace$12;->Mc:Lcom/android/launcher3/Workspace;

    iput-object p2, p0, Lcom/android/launcher3/Workspace$12;->Mp:Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 4

    .line 4139
    instance-of v0, p1, Lcom/android/launcher3/bb;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    instance-of v0, p2, Lcom/android/launcher3/BubbleTextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/launcher3/Workspace$12;->Mp:Ljava/util/HashSet;

    .line 4140
    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4141
    check-cast p1, Lcom/android/launcher3/bb;

    .line 4142
    check-cast p2, Lcom/android/launcher3/BubbleTextView;

    .line 4143
    invoke-virtual {p2}, Lcom/android/launcher3/BubbleTextView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 4144
    instance-of v2, v0, Lcom/android/launcher3/graphics/PreloadIconDrawable;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    check-cast v0, Lcom/android/launcher3/graphics/PreloadIconDrawable;

    .line 4145
    invoke-virtual {v0}, Lcom/android/launcher3/graphics/PreloadIconDrawable;->hasNotCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 4146
    :goto_0
    invoke-virtual {p1}, Lcom/android/launcher3/bb;->mr()Z

    move-result v2

    if-eq v2, v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {p2, p1, v3}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/bb;Z)V

    :cond_2
    return v1
.end method
