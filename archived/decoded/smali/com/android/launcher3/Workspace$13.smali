.class Lcom/android/launcher3/Workspace$13;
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

.field final synthetic Mq:Ljava/util/HashSet;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;Ljava/util/HashSet;)V
    .locals 0

    .line 4154
    iput-object p1, p0, Lcom/android/launcher3/Workspace$13;->Mc:Lcom/android/launcher3/Workspace;

    iput-object p2, p0, Lcom/android/launcher3/Workspace$13;->Mq:Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 3

    .line 4157
    instance-of p2, p1, Lcom/android/launcher3/q;

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/android/launcher3/Workspace$13;->Mq:Ljava/util/HashSet;

    iget-wide v1, p1, Lcom/android/launcher3/aa;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 4158
    check-cast p1, Lcom/android/launcher3/q;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/q;->Z(Z)V

    :cond_0
    return v0
.end method
