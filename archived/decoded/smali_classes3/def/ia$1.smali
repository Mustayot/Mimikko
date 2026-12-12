.class Ldef/ia$1;
.super Ljava/lang/Object;
.source "RandomCompat.java"

# interfaces
.implements Ldef/jc;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ia;->uU()Ldef/hs;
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

    .line 123
    iput-object p1, p0, Ldef/ia$1;->aqI:Ldef/ia;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAsInt()I
    .locals 1

    .line 126
    iget-object v0, p0, Ldef/ia$1;->aqI:Ldef/ia;

    invoke-static {v0}, Ldef/ia;->a(Ldef/ia;)Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    return v0
.end method
