.class public final synthetic Ldef/-$$Lambda$axd$lO9KUKwAyXXn2B58IPzI3cnPStQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# instance fields
.field private final synthetic f$0:Ldef/axd;


# direct methods
.method public synthetic constructor <init>(Ldef/axd;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$axd$lO9KUKwAyXXn2B58IPzI3cnPStQ;->f$0:Ldef/axd;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$axd$lO9KUKwAyXXn2B58IPzI3cnPStQ;->f$0:Ldef/axd;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Ldef/axd;->lambda$lO9KUKwAyXXn2B58IPzI3cnPStQ(Ldef/axd;Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
