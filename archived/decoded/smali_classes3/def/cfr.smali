.class public interface abstract Ldef/cfr;
.super Ljava/lang/Object;
.source "JoinPoint.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/cfr$a;,
        Ldef/cfr$b;
    }
.end annotation


# static fields
.field public static final eaL:Ljava/lang/String; = "method-execution"

.field public static final eaM:Ljava/lang/String; = "method-call"

.field public static final eaN:Ljava/lang/String; = "constructor-execution"

.field public static final eaO:Ljava/lang/String; = "constructor-call"

.field public static final eaP:Ljava/lang/String; = "field-get"

.field public static final eaQ:Ljava/lang/String; = "field-set"

.field public static final eaR:Ljava/lang/String; = "staticinitialization"

.field public static final eaS:Ljava/lang/String; = "preinitialization"

.field public static final eaT:Ljava/lang/String; = "initialization"

.field public static final eaU:Ljava/lang/String; = "exception-handler"

.field public static final eaV:Ljava/lang/String; = "lock"

.field public static final eaW:Ljava/lang/String; = "unlock"

.field public static final eaX:Ljava/lang/String; = "adviceexecution"


# virtual methods
.method public abstract aWk()Ljava/lang/String;
.end method

.method public abstract aWl()Ljava/lang/Object;
.end method

.method public abstract aWm()[Ljava/lang/Object;
.end method

.method public abstract aWn()Ldef/cfu;
.end method

.method public abstract aWo()Lorg/aspectj/lang/reflect/ab;
.end method

.method public abstract aWp()Ljava/lang/String;
.end method

.method public abstract aWq()Ldef/cfr$b;
.end method

.method public abstract getTarget()Ljava/lang/Object;
.end method

.method public abstract toShortString()Ljava/lang/String;
.end method

.method public abstract toString()Ljava/lang/String;
.end method
