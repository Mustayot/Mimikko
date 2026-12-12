.class public final synthetic Ldef/-$$Lambda$bka$XCMynONJmaDGi3Fx7yAJeaXO4S4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/bka;


# direct methods
.method public synthetic constructor <init>(Ldef/bka;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bka$XCMynONJmaDGi3Fx7yAJeaXO4S4;->f$0:Ldef/bka;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bka$XCMynONJmaDGi3Fx7yAJeaXO4S4;->f$0:Ldef/bka;

    invoke-static {v0, p1}, Ldef/bka;->lambda$XCMynONJmaDGi3Fx7yAJeaXO4S4(Ldef/bka;Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object p1

    return-object p1
.end method
