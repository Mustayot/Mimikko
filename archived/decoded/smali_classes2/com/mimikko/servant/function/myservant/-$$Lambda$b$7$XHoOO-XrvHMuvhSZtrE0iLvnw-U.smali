.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$b$7$XHoOO-XrvHMuvhSZtrE0iLvnw-U;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/function/myservant/b$7;

.field private final synthetic f$1:Lcom/mimikko/servant/beans/VoicePackageInfo;

.field private final synthetic f$2:Lcom/mimikko/common/bean/c;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/function/myservant/b$7;Lcom/mimikko/servant/beans/VoicePackageInfo;Lcom/mimikko/common/bean/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$7$XHoOO-XrvHMuvhSZtrE0iLvnw-U;->f$0:Lcom/mimikko/servant/function/myservant/b$7;

    iput-object p2, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$7$XHoOO-XrvHMuvhSZtrE0iLvnw-U;->f$1:Lcom/mimikko/servant/beans/VoicePackageInfo;

    iput-object p3, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$7$XHoOO-XrvHMuvhSZtrE0iLvnw-U;->f$2:Lcom/mimikko/common/bean/c;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$7$XHoOO-XrvHMuvhSZtrE0iLvnw-U;->f$0:Lcom/mimikko/servant/function/myservant/b$7;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$7$XHoOO-XrvHMuvhSZtrE0iLvnw-U;->f$1:Lcom/mimikko/servant/beans/VoicePackageInfo;

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$7$XHoOO-XrvHMuvhSZtrE0iLvnw-U;->f$2:Lcom/mimikko/common/bean/c;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, v2, p1}, Lcom/mimikko/servant/function/myservant/b$7;->lambda$XHoOO-XrvHMuvhSZtrE0iLvnw-U(Lcom/mimikko/servant/function/myservant/b$7;Lcom/mimikko/servant/beans/VoicePackageInfo;Lcom/mimikko/common/bean/c;Ljava/lang/Boolean;)V

    return-void
.end method
