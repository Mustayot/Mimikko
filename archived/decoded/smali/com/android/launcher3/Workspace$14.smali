.class Lcom/android/launcher3/Workspace$14;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Lcom/android/launcher3/Workspace$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->c(Ljava/util/Set;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AN:Ljava/util/Set;

.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final synthetic Mq:Ljava/util/HashSet;

.field final synthetic Mr:Lcom/android/launcher3/util/u;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/util/u;Ljava/util/Set;Ljava/util/HashSet;)V
    .locals 0

    .line 4169
    iput-object p1, p0, Lcom/android/launcher3/Workspace$14;->Mc:Lcom/android/launcher3/Workspace;

    iput-object p2, p0, Lcom/android/launcher3/Workspace$14;->Mr:Lcom/android/launcher3/util/u;

    iput-object p3, p0, Lcom/android/launcher3/Workspace$14;->AN:Ljava/util/Set;

    iput-object p4, p0, Lcom/android/launcher3/Workspace$14;->Mq:Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 2

    .line 4172
    instance-of v0, p1, Lcom/android/launcher3/bb;

    if-eqz v0, :cond_0

    instance-of v0, p2, Lcom/android/launcher3/BubbleTextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Workspace$14;->Mr:Lcom/android/launcher3/util/u;

    .line 4173
    invoke-virtual {v0, p1}, Lcom/android/launcher3/util/u;->v(Lcom/android/launcher3/aa;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4174
    iget-object v0, p0, Lcom/android/launcher3/Workspace$14;->AN:Ljava/util/Set;

    iget-object v1, p0, Lcom/android/launcher3/Workspace$14;->Mr:Lcom/android/launcher3/util/u;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4175
    check-cast p2, Lcom/android/launcher3/BubbleTextView;

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/aa;Z)V

    .line 4176
    iget-object p2, p0, Lcom/android/launcher3/Workspace$14;->Mq:Ljava/util/HashSet;

    iget-wide v0, p1, Lcom/android/launcher3/aa;->tH:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
