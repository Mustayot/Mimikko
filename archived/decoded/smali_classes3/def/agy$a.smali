.class Ldef/agy$a;
.super Ljava/lang/Object;
.source "IntHashMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/agy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field aVL:I

.field boP:Ldef/agy$a;

.field key:I

.field value:Ljava/lang/Object;


# direct methods
.method protected constructor <init>(IILjava/lang/Object;Ldef/agy$a;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput p1, p0, Ldef/agy$a;->aVL:I

    .line 83
    iput p2, p0, Ldef/agy$a;->key:I

    .line 84
    iput-object p3, p0, Ldef/agy$a;->value:Ljava/lang/Object;

    .line 85
    iput-object p4, p0, Ldef/agy$a;->boP:Ldef/agy$a;

    return-void
.end method
