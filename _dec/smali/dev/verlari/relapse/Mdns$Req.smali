.class final Ldev/verlari/relapse/Mdns$Req;
.super Ljava/lang/Object;
.source "Mdns.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/verlari/relapse/Mdns;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Req"
.end annotation


# instance fields
.field final info:Landroid/net/nsd/NsdServiceInfo;

.field final map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/verlari/relapse/Mdns$Svc;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/net/nsd/NsdServiceInfo;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/nsd/NsdServiceInfo;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/verlari/relapse/Mdns$Svc;",
            ">;)V"
        }
    .end annotation

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Ldev/verlari/relapse/Mdns$Req;->info:Landroid/net/nsd/NsdServiceInfo;

    .line 53
    iput-object p2, p0, Ldev/verlari/relapse/Mdns$Req;->map:Ljava/util/Map;

    .line 54
    return-void
.end method
