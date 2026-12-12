.class Lcom/android/launcher3/Workspace$7;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Lcom/android/launcher3/Workspace$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->x(J)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final synthetic Ml:J


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;J)V
    .locals 0

    .line 3967
    iput-object p1, p0, Lcom/android/launcher3/Workspace$7;->Mc:Lcom/android/launcher3/Workspace;

    iput-wide p2, p0, Lcom/android/launcher3/Workspace$7;->Ml:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 3

    if-eqz p1, :cond_0

    .line 3971
    iget-wide p1, p1, Lcom/android/launcher3/aa;->id:J

    iget-wide v0, p0, Lcom/android/launcher3/Workspace$7;->Ml:J

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
