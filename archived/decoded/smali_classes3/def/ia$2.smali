.class Ldef/ia$2;
.super Ljava/lang/Object;
.source "RandomCompat.java"

# interfaces
.implements Ldef/jk;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ia;->uV()Ldef/ht;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aqI:Ldef/ia;


# direct methods
.method constructor <init>(Ldef/ia;)V
    .locals 0

    .line 141
    iput-object p1, p0, Ldef/ia$2;->aqI:Ldef/ia;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAsLong()J
    .locals 2

    .line 144
    iget-object v0, p0, Ldef/ia$2;->aqI:Ldef/ia;

    invoke-static {v0}, Ldef/ia;->a(Ldef/ia;)Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    return-wide v0
.end method
