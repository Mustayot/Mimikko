.class public final synthetic Lcom/android/launcher3/-$$Lambda$Workspace$oJ3fU2Ew1ErnrcVzfN4OLmxkACg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/android/launcher3/Workspace$c;


# instance fields
.field private final synthetic f$0:Lcom/android/launcher3/Workspace$c;

.field private final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/android/launcher3/Workspace$c;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/-$$Lambda$Workspace$oJ3fU2Ew1ErnrcVzfN4OLmxkACg;->f$0:Lcom/android/launcher3/Workspace$c;

    iput-object p2, p0, Lcom/android/launcher3/-$$Lambda$Workspace$oJ3fU2Ew1ErnrcVzfN4OLmxkACg;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 2

    iget-object v0, p0, Lcom/android/launcher3/-$$Lambda$Workspace$oJ3fU2Ew1ErnrcVzfN4OLmxkACg;->f$0:Lcom/android/launcher3/Workspace$c;

    iget-object v1, p0, Lcom/android/launcher3/-$$Lambda$Workspace$oJ3fU2Ew1ErnrcVzfN4OLmxkACg;->f$1:Ljava/util/List;

    invoke-static {v0, v1, p1, p2}, Lcom/android/launcher3/Workspace;->lambda$oJ3fU2Ew1ErnrcVzfN4OLmxkACg(Lcom/android/launcher3/Workspace$c;Ljava/util/List;Lcom/android/launcher3/aa;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
