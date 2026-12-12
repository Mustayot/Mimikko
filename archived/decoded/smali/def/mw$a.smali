.class final Ldef/mw$a;
.super Ljava/lang/Object;
.source "SizeStrategy.java"

# interfaces
.implements Ldef/mt;


# annotations
.annotation build Landroid/support/annotation/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/mw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "a"
.end annotation


# instance fields
.field private final aBH:Ldef/mw$b;

.field size:I


# direct methods
.method constructor <init>(Ldef/mw$b;)V
    .locals 0

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    iput-object p1, p0, Ldef/mw$a;->aBH:Ldef/mw$b;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 140
    instance-of v0, p1, Ldef/mw$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 141
    check-cast p1, Ldef/mw$a;

    .line 142
    iget v0, p0, Ldef/mw$a;->size:I

    iget p1, p1, Ldef/mw$a;->size:I

    if-ne v0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 1

    .line 149
    iget v0, p0, Ldef/mw$a;->size:I

    return v0
.end method

.method public init(I)V
    .locals 0

    .line 135
    iput p1, p0, Ldef/mw$a;->size:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 156
    iget v0, p0, Ldef/mw$a;->size:I

    invoke-static {v0}, Ldef/mw;->cy(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public ya()V
    .locals 1

    .line 161
    iget-object v0, p0, Ldef/mw$a;->aBH:Ldef/mw$b;

    invoke-virtual {v0, p0}, Ldef/mw$b;->a(Ldef/mt;)V

    return-void
.end method
