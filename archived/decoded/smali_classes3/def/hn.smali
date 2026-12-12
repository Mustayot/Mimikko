.class public final Ldef/hn;
.super Ljava/lang/Object;
.source "Collectors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/hn$a;,
        Ldef/hn$c;,
        Ldef/hn$b;
    }
.end annotation


# static fields
.field private static final apA:Ldef/js;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/js<",
            "[J>;"
        }
    .end annotation
.end field

.field private static final apB:Ldef/js;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/js<",
            "[D>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Ldef/hn$1;

    invoke-direct {v0}, Ldef/hn$1;-><init>()V

    sput-object v0, Ldef/hn;->apA:Ldef/js;

    .line 27
    new-instance v0, Ldef/hn$12;

    invoke-direct {v0}, Ldef/hn$12;-><init>()V

    sput-object v0, Ldef/hn;->apB:Ldef/js;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/hm;Ldef/is;)Ldef/hm;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "IR:",
            "Ljava/lang/Object;",
            "OR:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/hm<",
            "TT;TA;TIR;>;",
            "Ldef/is<",
            "TIR;TOR;>;)",
            "Ldef/hm<",
            "TT;TA;TOR;>;"
        }
    .end annotation

    .line 658
    invoke-interface {p0}, Ldef/hm;->tG()Ldef/is;

    move-result-object v0

    if-nez v0, :cond_0

    .line 660
    invoke-static {}, Ldef/hn;->tM()Ldef/is;

    move-result-object v0

    .line 662
    :cond_0
    new-instance v1, Ldef/hn$a;

    invoke-interface {p0}, Ldef/hm;->tE()Ldef/js;

    move-result-object v2

    invoke-interface {p0}, Ldef/hm;->tF()Ldef/ic;

    move-result-object p0

    .line 663
    invoke-static {v0, p1}, Ldef/is$a;->c(Ldef/is;Ldef/is;)Ldef/is;

    move-result-object p1

    invoke-direct {v1, v2, p0, p1}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v1
.end method

.method private static a(Ldef/ic;)Ldef/hm;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ic<",
            "[JTT;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 314
    new-instance v0, Ldef/hn$a;

    sget-object v1, Ldef/hn;->apA:Ldef/js;

    new-instance v2, Ldef/hn$7;

    invoke-direct {v2}, Ldef/hn$7;-><init>()V

    invoke-direct {v0, v1, p0, v2}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v0
.end method

.method public static a(Ldef/is;)Ldef/hm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "K:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TK;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/util/Map<",
            "TK;TT;>;>;"
        }
    .end annotation

    .line 120
    invoke-static {}, Ldef/km$a;->vo()Ldef/km;

    move-result-object v0

    invoke-static {p0, v0}, Ldef/hn;->a(Ldef/is;Ldef/is;)Ldef/hm;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/is;Ldef/hm;)Ldef/hm;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TU;>;",
            "Ldef/hm<",
            "-TU;TA;TR;>;)",
            "Ldef/hm<",
            "TT;*TR;>;"
        }
    .end annotation

    .line 590
    invoke-interface {p1}, Ldef/hm;->tF()Ldef/ic;

    move-result-object v0

    .line 591
    new-instance v1, Ldef/hn$a;

    .line 593
    invoke-interface {p1}, Ldef/hm;->tE()Ldef/js;

    move-result-object v2

    new-instance v3, Ldef/hn$27;

    invoke-direct {v3, v0, p0}, Ldef/hn$27;-><init>(Ldef/ic;Ldef/is;)V

    .line 602
    invoke-interface {p1}, Ldef/hm;->tG()Ldef/is;

    move-result-object p0

    invoke-direct {v1, v2, v3, p0}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v1
.end method

.method public static a(Ldef/is;Ldef/is;)Ldef/hm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TK;>;",
            "Ldef/is<",
            "-TT;+TV;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/util/Map<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 137
    invoke-static {}, Ldef/hn;->tL()Ldef/js;

    move-result-object v0

    .line 136
    invoke-static {p0, p1, v0}, Ldef/hn;->a(Ldef/is;Ldef/is;Ldef/js;)Ldef/hm;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/is;Ldef/is;Ldef/js;)Ldef/hm;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            "M::",
            "Ljava/util/Map<",
            "TK;TV;>;>(",
            "Ldef/is<",
            "-TT;+TK;>;",
            "Ldef/is<",
            "-TT;+TV;>;",
            "Ldef/js<",
            "TM;>;)",
            "Ldef/hm<",
            "TT;*TM;>;"
        }
    .end annotation

    .line 156
    new-instance v0, Ldef/hn$a;

    new-instance v1, Ldef/hn$40;

    invoke-direct {v1, p0, p1}, Ldef/hn$40;-><init>(Ldef/is;Ldef/is;)V

    invoke-direct {v0, p2, v1}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;)V

    return-object v0
.end method

.method public static a(Ldef/is;Ldef/js;Ldef/hm;)Ldef/hm;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "K:",
            "Ljava/lang/Object;",
            "D:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "M::",
            "Ljava/util/Map<",
            "TK;TD;>;>(",
            "Ldef/is<",
            "-TT;+TK;>;",
            "Ldef/js<",
            "TM;>;",
            "Ldef/hm<",
            "-TT;TA;TD;>;)",
            "Ldef/hm<",
            "TT;*TM;>;"
        }
    .end annotation

    .line 722
    invoke-interface {p2}, Ldef/hm;->tG()Ldef/is;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 725
    new-instance v1, Ldef/hn$29;

    invoke-direct {v1, v0}, Ldef/hn$29;-><init>(Ldef/is;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 743
    :goto_0
    new-instance v0, Ldef/hn$a;

    new-instance v2, Ldef/hn$30;

    invoke-direct {v2, p0, p2}, Ldef/hn$30;-><init>(Ldef/is;Ldef/hm;)V

    invoke-direct {v0, p1, v2, v1}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v0
.end method

.method public static a(Ldef/jr;)Ldef/hm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/util/Map<",
            "Ljava/lang/Boolean;",
            "Ljava/util/List<",
            "TT;>;>;>;"
        }
    .end annotation

    .line 777
    invoke-static {}, Ldef/hn;->tH()Ldef/hm;

    move-result-object v0

    invoke-static {p0, v0}, Ldef/hn;->b(Ldef/jr;Ldef/hm;)Ldef/hm;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/jr;Ldef/hm;)Ldef/hm;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jr<",
            "-TT;>;",
            "Ldef/hm<",
            "-TT;TA;TR;>;)",
            "Ldef/hm<",
            "TT;*TR;>;"
        }
    .end annotation

    .line 558
    invoke-interface {p1}, Ldef/hm;->tF()Ldef/ic;

    move-result-object v0

    .line 559
    new-instance v1, Ldef/hn$a;

    .line 561
    invoke-interface {p1}, Ldef/hm;->tE()Ldef/js;

    move-result-object v2

    new-instance v3, Ldef/hn$26;

    invoke-direct {v3, p0, v0}, Ldef/hn$26;-><init>(Ldef/jr;Ldef/ic;)V

    .line 571
    invoke-interface {p1}, Ldef/hm;->tG()Ldef/is;

    move-result-object p0

    invoke-direct {v1, v2, v3, p0}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v1
.end method

.method public static a(Ldef/js;)Ldef/hm;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R::",
            "Ljava/util/Collection<",
            "TT;>;>(",
            "Ldef/js<",
            "TR;>;)",
            "Ldef/hm<",
            "TT;*TR;>;"
        }
    .end annotation

    .line 46
    new-instance v0, Ldef/hn$a;

    new-instance v1, Ldef/hn$23;

    invoke-direct {v1}, Ldef/hn$23;-><init>()V

    invoke-direct {v0, p0, v1}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;)V

    return-object v0
.end method

.method public static a(Ldef/kj;)Ldef/hm;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/kj<",
            "-TT;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 339
    new-instance v0, Ldef/hn$a;

    sget-object v1, Ldef/hn;->apB:Ldef/js;

    new-instance v2, Ldef/hn$8;

    invoke-direct {v2, p0}, Ldef/hn$8;-><init>(Ldef/kj;)V

    new-instance p0, Ldef/hn$9;

    invoke-direct {p0}, Ldef/hn$9;-><init>()V

    invoke-direct {v0, v1, v2, p0}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v0
.end method

.method public static a(Ldef/kk;)Ldef/hm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/kk<",
            "-TT;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 286
    new-instance v0, Ldef/hn$5;

    invoke-direct {v0, p0}, Ldef/hn$5;-><init>(Ldef/kk;)V

    invoke-static {v0}, Ldef/hn;->a(Ldef/ic;)Ldef/hm;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/kl;)Ldef/hm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/kl<",
            "-TT;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 304
    new-instance v0, Ldef/hn$6;

    invoke-direct {v0, p0}, Ldef/hn$6;-><init>(Ldef/kl;)V

    invoke-static {v0}, Ldef/hn;->a(Ldef/ic;)Ldef/hm;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ldef/hm;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            ")",
            "Ldef/hm<",
            "Ljava/lang/CharSequence;",
            "*",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Ldef/hn;->a(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Ldef/hm;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Ldef/hm;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/String;",
            ")",
            "Ldef/hm<",
            "Ljava/lang/CharSequence;",
            "*",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 222
    new-instance v0, Ldef/hn$a;

    new-instance v1, Ldef/hn$41;

    invoke-direct {v1}, Ldef/hn$41;-><init>()V

    new-instance v2, Ldef/hn$2;

    invoke-direct {v2, p0, p1}, Ldef/hn$2;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    new-instance p0, Ldef/hn$3;

    invoke-direct {p0, p3, p2}, Ldef/hn$3;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;)V

    invoke-direct {v0, v1, v2, p0}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v0
.end method

.method public static a(Ljava/lang/Object;Ldef/ie;)Ldef/hm;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ldef/ie<",
            "TT;>;)",
            "Ldef/hm<",
            "TT;*TT;>;"
        }
    .end annotation

    .line 479
    new-instance v0, Ldef/hn$a;

    new-instance v1, Ldef/hn$19;

    invoke-direct {v1, p0}, Ldef/hn$19;-><init>(Ljava/lang/Object;)V

    new-instance p0, Ldef/hn$20;

    invoke-direct {p0, p1}, Ldef/hn$20;-><init>(Ldef/ie;)V

    new-instance p1, Ldef/hn$21;

    invoke-direct {p1}, Ldef/hn$21;-><init>()V

    invoke-direct {v0, v1, p0, p1}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v0
.end method

.method public static a(Ljava/lang/Object;Ldef/is;Ldef/ie;)Ldef/hm;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(TR;",
            "Ldef/is<",
            "-TT;+TR;>;",
            "Ldef/ie<",
            "TR;>;)",
            "Ldef/hm<",
            "TT;*TR;>;"
        }
    .end annotation

    .line 519
    new-instance v0, Ldef/hn$a;

    new-instance v1, Ldef/hn$22;

    invoke-direct {v1, p0}, Ldef/hn$22;-><init>(Ljava/lang/Object;)V

    new-instance p0, Ldef/hn$24;

    invoke-direct {p0, p2, p1}, Ldef/hn$24;-><init>(Ldef/ie;Ldef/is;)V

    new-instance p1, Ldef/hn$25;

    invoke-direct {p1}, Ldef/hn$25;-><init>()V

    invoke-direct {v0, v1, p0, p1}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v0
.end method

.method public static b(Ldef/is;)Ldef/hm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;",
            "Ljava/lang/Double;",
            ">;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 268
    new-instance v0, Ldef/hn$4;

    invoke-direct {v0, p0}, Ldef/hn$4;-><init>(Ldef/is;)V

    invoke-static {v0}, Ldef/hn;->a(Ldef/kj;)Ldef/hm;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ldef/is;Ldef/hm;)Ldef/hm;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+",
            "Ldef/ib<",
            "+TU;>;>;",
            "Ldef/hm<",
            "-TU;TA;TR;>;)",
            "Ldef/hm<",
            "TT;*TR;>;"
        }
    .end annotation

    .line 622
    invoke-interface {p1}, Ldef/hm;->tF()Ldef/ic;

    move-result-object v0

    .line 623
    new-instance v1, Ldef/hn$a;

    .line 625
    invoke-interface {p1}, Ldef/hm;->tE()Ldef/js;

    move-result-object v2

    new-instance v3, Ldef/hn$28;

    invoke-direct {v3, p0, v0}, Ldef/hn$28;-><init>(Ldef/is;Ldef/ic;)V

    .line 641
    invoke-interface {p1}, Ldef/hm;->tG()Ldef/is;

    move-result-object p0

    invoke-direct {v1, v2, v3, p0}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v1
.end method

.method public static b(Ldef/jr;Ldef/hm;)Ldef/hm;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "D:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jr<",
            "-TT;>;",
            "Ldef/hm<",
            "-TT;TA;TD;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/util/Map<",
            "Ljava/lang/Boolean;",
            "TD;>;>;"
        }
    .end annotation

    .line 796
    invoke-interface {p1}, Ldef/hm;->tF()Ldef/ic;

    move-result-object v0

    .line 797
    new-instance v1, Ldef/hn$a;

    new-instance v2, Ldef/hn$31;

    invoke-direct {v2, p1}, Ldef/hn$31;-><init>(Ldef/hm;)V

    new-instance v3, Ldef/hn$32;

    invoke-direct {v3, v0, p0}, Ldef/hn$32;-><init>(Ldef/ic;Ldef/jr;)V

    new-instance p0, Ldef/hn$33;

    invoke-direct {p0, p1}, Ldef/hn$33;-><init>(Ldef/hm;)V

    invoke-direct {v1, v2, v3, p0}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v1
.end method

.method public static b(Ldef/kj;)Ldef/hm;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/kj<",
            "-TT;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 433
    new-instance v0, Ldef/hn$a;

    sget-object v1, Ldef/hn;->apB:Ldef/js;

    new-instance v2, Ldef/hn$16;

    invoke-direct {v2, p0}, Ldef/hn$16;-><init>(Ldef/kj;)V

    new-instance p0, Ldef/hn$17;

    invoke-direct {p0}, Ldef/hn$17;-><init>()V

    invoke-direct {v0, v1, v2, p0}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v0
.end method

.method public static b(Ldef/kk;)Ldef/hm;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/kk<",
            "-TT;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 370
    new-instance v0, Ldef/hn$a;

    new-instance v1, Ldef/hn$10;

    invoke-direct {v1}, Ldef/hn$10;-><init>()V

    new-instance v2, Ldef/hn$11;

    invoke-direct {v2, p0}, Ldef/hn$11;-><init>(Ldef/kk;)V

    new-instance p0, Ldef/hn$13;

    invoke-direct {p0}, Ldef/hn$13;-><init>()V

    invoke-direct {v0, v1, v2, p0}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v0
.end method

.method public static b(Ldef/kl;)Ldef/hm;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/kl<",
            "-TT;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 404
    new-instance v0, Ldef/hn$a;

    sget-object v1, Ldef/hn;->apA:Ldef/js;

    new-instance v2, Ldef/hn$14;

    invoke-direct {v2, p0}, Ldef/hn$14;-><init>(Ldef/kl;)V

    new-instance p0, Ldef/hn$15;

    invoke-direct {p0}, Ldef/hn$15;-><init>()V

    invoke-direct {v0, v1, v2, p0}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-object v0
.end method

.method public static c(Ldef/is;)Ldef/hm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "K:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TK;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/util/Map<",
            "TK;",
            "Ljava/util/List<",
            "TT;>;>;>;"
        }
    .end annotation

    .line 678
    invoke-static {}, Ldef/hn;->tH()Ldef/hm;

    move-result-object v0

    invoke-static {p0, v0}, Ldef/hn;->c(Ldef/is;Ldef/hm;)Ldef/hm;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ldef/is;Ldef/hm;)Ldef/hm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "K:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "D:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TK;>;",
            "Ldef/hm<",
            "-TT;TA;TD;>;)",
            "Ldef/hm<",
            "TT;*",
            "Ljava/util/Map<",
            "TK;TD;>;>;"
        }
    .end annotation

    .line 698
    invoke-static {}, Ldef/hn;->tL()Ldef/js;

    move-result-object v0

    .line 697
    invoke-static {p0, v0, p1}, Ldef/hn;->a(Ldef/is;Ldef/js;Ldef/hm;)Ldef/hm;

    move-result-object p0

    return-object p0
.end method

.method public static d(Ljava/lang/CharSequence;)Ldef/hm;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            ")",
            "Ldef/hm<",
            "Ljava/lang/CharSequence;",
            "*",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, ""

    const-string v1, ""

    .line 193
    invoke-static {p0, v0, v1}, Ldef/hn;->a(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ldef/hm;

    move-result-object p0

    return-object p0
.end method

.method public static tH()Ldef/hm;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/hm<",
            "TT;*",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    .line 66
    new-instance v0, Ldef/hn$a;

    new-instance v1, Ldef/hn$34;

    invoke-direct {v1}, Ldef/hn$34;-><init>()V

    new-instance v2, Ldef/hn$37;

    invoke-direct {v2}, Ldef/hn$37;-><init>()V

    invoke-direct {v0, v1, v2}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;)V

    return-object v0
.end method

.method public static tI()Ldef/hm;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/hm<",
            "TT;*",
            "Ljava/util/Set<",
            "TT;>;>;"
        }
    .end annotation

    .line 91
    new-instance v0, Ldef/hn$a;

    new-instance v1, Ldef/hn$38;

    invoke-direct {v1}, Ldef/hn$38;-><init>()V

    new-instance v2, Ldef/hn$39;

    invoke-direct {v2}, Ldef/hn$39;-><init>()V

    invoke-direct {v0, v1, v2}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;)V

    return-object v0
.end method

.method public static tJ()Ldef/hm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/hm<",
            "Ljava/lang/CharSequence;",
            "*",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, ""

    .line 183
    invoke-static {v0}, Ldef/hn;->d(Ljava/lang/CharSequence;)Ldef/hm;

    move-result-object v0

    return-object v0
.end method

.method public static tK()Ldef/hm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/hm<",
            "TT;*",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 460
    new-instance v0, Ldef/hn$18;

    invoke-direct {v0}, Ldef/hn$18;-><init>()V

    invoke-static {v0}, Ldef/hn;->b(Ldef/kl;)Ldef/hm;

    move-result-object v0

    return-object v0
.end method

.method private static tL()Ldef/js;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/js<",
            "Ljava/util/Map<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 830
    new-instance v0, Ldef/hn$35;

    invoke-direct {v0}, Ldef/hn$35;-><init>()V

    return-object v0
.end method

.method static tM()Ldef/is;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/is<",
            "TA;TR;>;"
        }
    .end annotation

    .line 841
    new-instance v0, Ldef/hn$36;

    invoke-direct {v0}, Ldef/hn$36;-><init>()V

    return-object v0
.end method
