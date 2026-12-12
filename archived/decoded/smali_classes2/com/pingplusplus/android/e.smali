.class public Lcom/pingplusplus/android/e;
.super Ljava/lang/Object;
.source ""


# instance fields
.field public a:I

.field public b:Ljava/lang/String;

.field public c:Lcom/pingplusplus/android/c;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/util/Map;Lcom/pingplusplus/android/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Lcom/pingplusplus/android/c;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/pingplusplus/android/e;->a:I

    iput-object p2, p0, Lcom/pingplusplus/android/e;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/pingplusplus/android/e;->c:Lcom/pingplusplus/android/c;

    return-void
.end method
