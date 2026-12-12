.class final Ldef/cim$a;
.super Ljava/lang/Object;
.source "LongHashMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/cim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final eds:J

.field edt:Ldef/cim$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/cim$a<",
            "TT;>;"
        }
    .end annotation
.end field

.field value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(JLjava/lang/Object;Ldef/cim$a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JTT;",
            "Ldef/cim$a<",
            "TT;>;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-wide p1, p0, Ldef/cim$a;->eds:J

    .line 38
    iput-object p3, p0, Ldef/cim$a;->value:Ljava/lang/Object;

    .line 39
    iput-object p4, p0, Ldef/cim$a;->edt:Ldef/cim$a;

    return-void
.end method
