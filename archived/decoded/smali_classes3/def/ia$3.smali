.class Ldef/ia$3;
.super Ljava/lang/Object;
.source "RandomCompat.java"

# interfaces
.implements Ldef/io;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ia;->uW()Ldef/hp;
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

    .line 159
    iput-object p1, p0, Ldef/ia$3;->aqI:Ldef/ia;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAsDouble()D
    .locals 2

    .line 162
    iget-object v0, p0, Ldef/ia$3;->aqI:Ldef/ia;

    invoke-static {v0}, Ldef/ia;->a(Ldef/ia;)Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextDouble()D

    move-result-wide v0

    return-wide v0
.end method
