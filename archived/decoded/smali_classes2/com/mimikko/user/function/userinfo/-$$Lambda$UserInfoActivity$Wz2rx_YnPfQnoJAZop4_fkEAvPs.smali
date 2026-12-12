.class public final synthetic Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$Wz2rx_YnPfQnoJAZop4_fkEAvPs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/userinfo/UserInfoActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$Wz2rx_YnPfQnoJAZop4_fkEAvPs;->f$0:Lcom/mimikko/user/function/userinfo/UserInfoActivity;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$Wz2rx_YnPfQnoJAZop4_fkEAvPs;->f$0:Lcom/mimikko/user/function/userinfo/UserInfoActivity;

    check-cast p1, Lcom/mimikko/common/config/enums/Career;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->lambda$Wz2rx_YnPfQnoJAZop4_fkEAvPs(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Lcom/mimikko/common/config/enums/Career;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
