.class Lcom/pingplusplus/android/f$b;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pingplusplus/android/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/Object;

.field c:Ljava/lang/String;

.field d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field e:Lcom/pingplusplus/android/c;


# direct methods
.method public constructor <init>(Lcom/pingplusplus/android/f;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Lcom/pingplusplus/android/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/pingplusplus/android/c;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/pingplusplus/android/f$b;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/pingplusplus/android/f$b;->b:Ljava/lang/Object;

    iput-object p4, p0, Lcom/pingplusplus/android/f$b;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/pingplusplus/android/f$b;->d:Ljava/util/Map;

    iput-object p6, p0, Lcom/pingplusplus/android/f$b;->e:Lcom/pingplusplus/android/c;

    return-void
.end method
