.class Lcom/android/launcher3/allapps/c$1;
.super Ljava/lang/Object;
.source "AllAppsFastScrollHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/allapps/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Ov:Lcom/android/launcher3/allapps/c;


# direct methods
.method constructor <init>(Lcom/android/launcher3/allapps/c;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/android/launcher3/allapps/c$1;->Ov:Lcom/android/launcher3/allapps/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 58
    iget-object v0, p0, Lcom/android/launcher3/allapps/c$1;->Ov:Lcom/android/launcher3/allapps/c;

    iget v0, v0, Lcom/android/launcher3/allapps/c;->Or:I

    iget-object v1, p0, Lcom/android/launcher3/allapps/c$1;->Ov:Lcom/android/launcher3/allapps/c;

    iget-object v1, v1, Lcom/android/launcher3/allapps/c;->Os:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 59
    iget-object v0, p0, Lcom/android/launcher3/allapps/c$1;->Ov:Lcom/android/launcher3/allapps/c;

    invoke-static {v0}, Lcom/android/launcher3/allapps/c;->a(Lcom/android/launcher3/allapps/c;)Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/android/launcher3/allapps/c$1;->Ov:Lcom/android/launcher3/allapps/c;

    iget-object v2, v2, Lcom/android/launcher3/allapps/c;->Os:[I

    iget-object v3, p0, Lcom/android/launcher3/allapps/c$1;->Ov:Lcom/android/launcher3/allapps/c;

    iget v3, v3, Lcom/android/launcher3/allapps/c;->Or:I

    aget v2, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->scrollBy(II)V

    .line 60
    iget-object v0, p0, Lcom/android/launcher3/allapps/c$1;->Ov:Lcom/android/launcher3/allapps/c;

    iget v1, v0, Lcom/android/launcher3/allapps/c;->Or:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/android/launcher3/allapps/c;->Or:I

    .line 61
    iget-object v0, p0, Lcom/android/launcher3/allapps/c$1;->Ov:Lcom/android/launcher3/allapps/c;

    invoke-static {v0}, Lcom/android/launcher3/allapps/c;->a(Lcom/android/launcher3/allapps/c;)Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/allapps/c$1;->Ov:Lcom/android/launcher3/allapps/c;

    iget-object v1, v1, Lcom/android/launcher3/allapps/c;->Ot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->postOnAnimation(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
