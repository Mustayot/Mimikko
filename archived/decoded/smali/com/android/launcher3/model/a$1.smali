.class Lcom/android/launcher3/model/a$1;
.super Ljava/lang/Object;
.source "AddWorkspaceItemsTask.java"

# interfaces
.implements Lcom/android/launcher3/LauncherModel$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/a;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic acF:Ljava/util/ArrayList;

.field final synthetic acG:Ljava/util/ArrayList;

.field final synthetic acH:Lcom/android/launcher3/model/a;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/a;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/android/launcher3/model/a$1;->acH:Lcom/android/launcher3/model/a;

    iput-object p2, p0, Lcom/android/launcher3/model/a$1;->acF:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/android/launcher3/model/a$1;->acG:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/android/launcher3/LauncherModel$b;)V
    .locals 9

    .line 147
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 148
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 149
    iget-object v2, p0, Lcom/android/launcher3/model/a$1;->acF:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 150
    iget-object v2, p0, Lcom/android/launcher3/model/a$1;->acF:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/launcher3/model/a$1;->acF:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/aa;

    .line 151
    iget-wide v2, v2, Lcom/android/launcher3/aa;->tG:J

    .line 152
    iget-object v4, p0, Lcom/android/launcher3/model/a$1;->acF:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/aa;

    .line 153
    iget-wide v6, v5, Lcom/android/launcher3/aa;->tG:J

    cmp-long v8, v6, v2

    if-nez v8, :cond_0

    .line 154
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 156
    :cond_0
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 160
    :cond_1
    iget-object v2, p0, Lcom/android/launcher3/model/a$1;->acG:Ljava/util/ArrayList;

    invoke-interface {p1, v2, v1, v0}, Lcom/android/launcher3/LauncherModel$b;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    return-void
.end method
