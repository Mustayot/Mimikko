.class public Lcom/android/launcher3/widget/f;
.super Ljava/lang/Object;
.source "WidgetListRowEntry.java"


# instance fields
.field public final apd:Lcom/android/launcher3/model/l;

.field public final ape:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/model/p;",
            ">;"
        }
    .end annotation
.end field

.field public apf:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/model/l;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/model/l;",
            "Ljava/util/List<",
            "Lcom/android/launcher3/model/p;",
            ">;)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/launcher3/widget/f;->apd:Lcom/android/launcher3/model/l;

    .line 42
    iput-object p2, p0, Lcom/android/launcher3/widget/f;->ape:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/launcher3/widget/f;->apd:Lcom/android/launcher3/model/l;

    iget-object v1, v1, Lcom/android/launcher3/model/l;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/launcher3/widget/f;->ape:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
