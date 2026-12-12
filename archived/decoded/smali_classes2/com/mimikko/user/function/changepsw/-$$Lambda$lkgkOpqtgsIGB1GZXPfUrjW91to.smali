.class public final synthetic Lcom/mimikko/user/function/changepsw/-$$Lambda$lkgkOpqtgsIGB1GZXPfUrjW91to;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/changepsw/-$$Lambda$lkgkOpqtgsIGB1GZXPfUrjW91to;->f$0:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/-$$Lambda$lkgkOpqtgsIGB1GZXPfUrjW91to;->f$0:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
