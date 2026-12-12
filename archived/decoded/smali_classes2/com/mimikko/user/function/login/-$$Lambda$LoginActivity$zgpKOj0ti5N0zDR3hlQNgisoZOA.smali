.class public final synthetic Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$zgpKOj0ti5N0zDR3hlQNgisoZOA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/login/LoginActivity;

.field private final synthetic f$1:Lcom/mimikko/user/beans/OAuthPayload;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/login/LoginActivity;Lcom/mimikko/user/beans/OAuthPayload;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$zgpKOj0ti5N0zDR3hlQNgisoZOA;->f$0:Lcom/mimikko/user/function/login/LoginActivity;

    iput-object p2, p0, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$zgpKOj0ti5N0zDR3hlQNgisoZOA;->f$1:Lcom/mimikko/user/beans/OAuthPayload;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$zgpKOj0ti5N0zDR3hlQNgisoZOA;->f$0:Lcom/mimikko/user/function/login/LoginActivity;

    iget-object v1, p0, Lcom/mimikko/user/function/login/-$$Lambda$LoginActivity$zgpKOj0ti5N0zDR3hlQNgisoZOA;->f$1:Lcom/mimikko/user/beans/OAuthPayload;

    invoke-static {v0, v1, p1, p2}, Lcom/mimikko/user/function/login/LoginActivity;->lambda$zgpKOj0ti5N0zDR3hlQNgisoZOA(Lcom/mimikko/user/function/login/LoginActivity;Lcom/mimikko/user/beans/OAuthPayload;Landroid/content/DialogInterface;I)V

    return-void
.end method
