.class public final synthetic Lcom/mimikko/user/function/login/-$$Lambda$b$f0cXcy_zUP0YDMGinUp_lsiGAkU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/login/b;

.field private final synthetic f$1:Lcom/umeng/socialize/bean/SHARE_MEDIA;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/login/b;Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/login/-$$Lambda$b$f0cXcy_zUP0YDMGinUp_lsiGAkU;->f$0:Lcom/mimikko/user/function/login/b;

    iput-object p2, p0, Lcom/mimikko/user/function/login/-$$Lambda$b$f0cXcy_zUP0YDMGinUp_lsiGAkU;->f$1:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/mimikko/user/function/login/-$$Lambda$b$f0cXcy_zUP0YDMGinUp_lsiGAkU;->f$0:Lcom/mimikko/user/function/login/b;

    iget-object v1, p0, Lcom/mimikko/user/function/login/-$$Lambda$b$f0cXcy_zUP0YDMGinUp_lsiGAkU;->f$1:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, p1}, Lcom/mimikko/user/function/login/b;->lambda$f0cXcy_zUP0YDMGinUp_lsiGAkU(Lcom/mimikko/user/function/login/b;Lcom/umeng/socialize/bean/SHARE_MEDIA;Ljava/lang/Boolean;)V

    return-void
.end method
