.class public final Ldef/hw;
.super Ljava/lang/Object;
.source "OptionalBoolean.java"


# static fields
.field private static final aqB:Ldef/hw;

.field private static final aqC:Ldef/hw;

.field private static final aqD:Ldef/hw;


# instance fields
.field private final aqE:Z

.field private final value:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 20
    new-instance v0, Ldef/hw;

    invoke-direct {v0}, Ldef/hw;-><init>()V

    sput-object v0, Ldef/hw;->aqB:Ldef/hw;

    .line 21
    new-instance v0, Ldef/hw;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ldef/hw;-><init>(Z)V

    sput-object v0, Ldef/hw;->aqC:Ldef/hw;

    .line 22
    new-instance v0, Ldef/hw;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/hw;-><init>(Z)V

    sput-object v0, Ldef/hw;->aqD:Ldef/hw;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Ldef/hw;->aqE:Z

    .line 49
    iput-boolean v0, p0, Ldef/hw;->value:Z

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Ldef/hw;->aqE:Z

    .line 54
    iput-boolean p1, p0, Ldef/hw;->value:Z

    return-void
.end method

.method public static aX(Z)Ldef/hw;
    .locals 0

    if-eqz p0, :cond_0

    .line 40
    sget-object p0, Ldef/hw;->aqC:Ldef/hw;

    goto :goto_0

    :cond_0
    sget-object p0, Ldef/hw;->aqD:Ldef/hw;

    :goto_0
    return-object p0
.end method

.method public static uM()Ldef/hw;
    .locals 1

    .line 30
    sget-object v0, Ldef/hw;->aqB:Ldef/hw;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/ig;)Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ig<",
            "TU;>;)",
            "Ldef/hv<",
            "TU;>;"
        }
    .end annotation

    .line 201
    invoke-virtual {p0}, Ldef/hw;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 202
    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object p1

    return-object p1

    .line 204
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    iget-boolean v0, p0, Ldef/hw;->value:Z

    invoke-interface {p1, v0}, Ldef/ig;->ba(Z)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hv;->u(Ljava/lang/Object;)Ldef/hv;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/ih;)Ldef/hw;
    .locals 1

    .line 157
    invoke-virtual {p0}, Ldef/hw;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 158
    :cond_0
    iget-boolean v0, p0, Ldef/hw;->value:Z

    invoke-interface {p1, v0}, Ldef/ih;->bb(Z)Z

    move-result p1

    if-eqz p1, :cond_1

    move-object p1, p0

    goto :goto_0

    :cond_1
    invoke-static {}, Ldef/hw;->uM()Ldef/hw;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public a(Ldef/if;)V
    .locals 1

    .line 87
    iget-boolean v0, p0, Ldef/hw;->aqE:Z

    if-eqz v0, :cond_0

    .line 88
    iget-boolean v0, p0, Ldef/hw;->value:Z

    invoke-interface {p1, v0}, Ldef/if;->aZ(Z)V

    :cond_0
    return-void
.end method

.method public a(Ldef/if;Ljava/lang/Runnable;)V
    .locals 1

    .line 102
    iget-boolean v0, p0, Ldef/hw;->aqE:Z

    if-eqz v0, :cond_0

    .line 103
    iget-boolean p2, p0, Ldef/hw;->value:Z

    invoke-interface {p1, p2}, Ldef/if;->aZ(Z)V

    goto :goto_0

    .line 105
    :cond_0
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method public a(Ldef/ii;)Z
    .locals 1

    .line 242
    iget-boolean v0, p0, Ldef/hw;->aqE:Z

    if-eqz v0, :cond_0

    iget-boolean p1, p0, Ldef/hw;->value:Z

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ldef/ii;->getAsBoolean()Z

    move-result p1

    :goto_0
    return p1
.end method

.method public aY(Z)Z
    .locals 1

    .line 231
    iget-boolean v0, p0, Ldef/hw;->aqE:Z

    if-eqz v0, :cond_0

    iget-boolean p1, p0, Ldef/hw;->value:Z

    :cond_0
    return p1
.end method

.method public b(Ldef/if;)Ldef/hw;
    .locals 0

    .line 118
    invoke-virtual {p0, p1}, Ldef/hw;->a(Ldef/if;)V

    return-object p0
.end method

.method public b(Ldef/ih;)Ldef/hw;
    .locals 0

    .line 170
    invoke-static {p1}, Ldef/ih$a;->d(Ldef/ih;)Ldef/ih;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/hw;->a(Ldef/ih;)Ldef/hw;

    move-result-object p1

    return-object p1
.end method

.method public c(Ldef/ih;)Ldef/hw;
    .locals 1

    .line 183
    invoke-virtual {p0}, Ldef/hw;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 184
    invoke-static {}, Ldef/hw;->uM()Ldef/hw;

    move-result-object p1

    return-object p1

    .line 186
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    iget-boolean v0, p0, Ldef/hw;->value:Z

    invoke-interface {p1, v0}, Ldef/ih;->bb(Z)Z

    move-result p1

    invoke-static {p1}, Ldef/hw;->aX(Z)Ldef/hw;

    move-result-object p1

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 264
    :cond_0
    instance-of v1, p1, Ldef/hw;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 268
    :cond_1
    check-cast p1, Ldef/hw;

    .line 269
    iget-boolean v1, p0, Ldef/hw;->aqE:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p1, Ldef/hw;->aqE:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Ldef/hw;->value:Z

    iget-boolean p1, p1, Ldef/hw;->value:Z

    if-ne v1, p1, :cond_3

    goto :goto_0

    :cond_2
    iget-boolean v1, p0, Ldef/hw;->aqE:Z

    iget-boolean p1, p1, Ldef/hw;->aqE:Z

    if-ne v1, p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public f(Ldef/is;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "Ldef/hw;",
            "TR;>;)TR;"
        }
    .end annotation

    .line 145
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    invoke-interface {p1, p0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public g(Ldef/js;)Ldef/hw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/js<",
            "Ldef/hw;",
            ">;)",
            "Ldef/hw;"
        }
    .end annotation

    .line 219
    invoke-virtual {p0}, Ldef/hw;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 220
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/hw;

    return-object p1
.end method

.method public getAsBoolean()Z
    .locals 2

    .line 65
    iget-boolean v0, p0, Ldef/hw;->aqE:Z

    if-eqz v0, :cond_0

    .line 68
    iget-boolean v0, p0, Ldef/hw;->value:Z

    return v0

    .line 66
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "No value present"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public h(Ldef/js;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<X:",
            "Ljava/lang/Throwable;",
            ">(",
            "Ldef/js<",
            "TX;>;)Z^TX;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 254
    iget-boolean v0, p0, Ldef/hw;->aqE:Z

    if-eqz v0, :cond_0

    .line 255
    iget-boolean p1, p0, Ldef/hw;->value:Z

    return p1

    .line 257
    :cond_0
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public hashCode()I
    .locals 1

    .line 276
    iget-boolean v0, p0, Ldef/hw;->aqE:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldef/hw;->value:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x4cf

    goto :goto_0

    :cond_0
    const/16 v0, 0x4d5

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPresent()Z
    .locals 1

    .line 77
    iget-boolean v0, p0, Ldef/hw;->aqE:Z

    return v0
.end method

.method public n(Ljava/lang/Runnable;)Ldef/hw;
    .locals 1

    .line 129
    invoke-virtual {p0}, Ldef/hw;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 130
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 281
    iget-boolean v0, p0, Ldef/hw;->aqE:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldef/hw;->value:Z

    if-eqz v0, :cond_0

    const-string v0, "OptionalBoolean[true]"

    goto :goto_0

    :cond_0
    const-string v0, "OptionalBoolean[false]"

    goto :goto_0

    :cond_1
    const-string v0, "OptionalBoolean.empty"

    :goto_0
    return-object v0
.end method
