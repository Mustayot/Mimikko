.class public final synthetic Lcom/mimikko/user/theme/-$$Lambda$a$y0mXebdnx08QVsJ9AYmyoWXiXRg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/blo;

.field private final synthetic f$1:Lcom/mimikko/user/theme/ThemeInfo;


# direct methods
.method public synthetic constructor <init>(Ldef/blo;Lcom/mimikko/user/theme/ThemeInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/theme/-$$Lambda$a$y0mXebdnx08QVsJ9AYmyoWXiXRg;->f$0:Ldef/blo;

    iput-object p2, p0, Lcom/mimikko/user/theme/-$$Lambda$a$y0mXebdnx08QVsJ9AYmyoWXiXRg;->f$1:Lcom/mimikko/user/theme/ThemeInfo;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lcom/mimikko/user/theme/-$$Lambda$a$y0mXebdnx08QVsJ9AYmyoWXiXRg;->f$0:Ldef/blo;

    iget-object v1, p0, Lcom/mimikko/user/theme/-$$Lambda$a$y0mXebdnx08QVsJ9AYmyoWXiXRg;->f$1:Lcom/mimikko/user/theme/ThemeInfo;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/mimikko/user/theme/a;->lambda$y0mXebdnx08QVsJ9AYmyoWXiXRg(Ldef/blo;Lcom/mimikko/user/theme/ThemeInfo;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method
