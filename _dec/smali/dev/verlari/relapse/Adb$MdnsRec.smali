.class final Ldev/verlari/relapse/Adb$MdnsRec;
.super Ljava/lang/Object;
.source "Adb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/verlari/relapse/Adb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MdnsRec"
.end annotation


# instance fields
.field final host:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final port:I

.field final type:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 264
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 265
    iput-object p1, p0, Ldev/verlari/relapse/Adb$MdnsRec;->name:Ljava/lang/String;

    .line 266
    iput-object p2, p0, Ldev/verlari/relapse/Adb$MdnsRec;->type:Ljava/lang/String;

    .line 267
    iput-object p3, p0, Ldev/verlari/relapse/Adb$MdnsRec;->host:Ljava/lang/String;

    .line 268
    iput p4, p0, Ldev/verlari/relapse/Adb$MdnsRec;->port:I

    .line 269
    return-void
.end method


# virtual methods
.method connect()Z
    .locals 2

    .line 272
    iget-object v0, p0, Ldev/verlari/relapse/Adb$MdnsRec;->type:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "_adb-tls-connect"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method pairing()Z
    .locals 2

    .line 276
    iget-object v0, p0, Ldev/verlari/relapse/Adb$MdnsRec;->type:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "_adb-tls-pairing"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
