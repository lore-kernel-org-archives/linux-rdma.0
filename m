Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539840;
	b=yGcZAl4i3RaxJQdWQP0D00xmyORuH95Xo5VF6eE6oM50MnaP1fk6I7mI+kK8870SeXMF
	 rAT1PGw2UWAHqlGVLZrVChApe+YCfK+OTQ+uAJoWLKPakklyfIfCW2YGUo7GDV+p5q4pl
	 jNPnNZFEJUy0ptcbdkoQkB8qRh1Tb0Nn/mJtmbbBxKFNsjEbocW1/7q6KH0P9xOPabCDJ
	 cGjJD144mxzJh3qrYQuFuH7uM7tzx89RXnhoqfo8XiGnu9kYt62Xpw6twLBqe1uhE6iuS
	 aDfEAuVp/x+1CUP3gTva0GHjbdeOhIGL0SXgO6QyVYZRcdEMCEAdiSbf7DVQrfkMKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539840;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ETXPdHkur2soWBO4L/NY3C2DyP0/POKmrjjHRsP/IeM=;
	b=cHc7cRAyT4TP91m4eYxJgnXm0rqOpwM0pHRfxzcGtmM6uaW1T32njZ3zfvpDII8LVyJ9
	 DFgPmy0TSGJJN6ZrPD0fyCHFnERMtPVdyTsVafrZI70FK86tRJpvroGp5n8J/4IexouPx
	 ezrdK+xYx+igLX4nN3i6v6JH3KW9NvPlVJS76D/+DLJn63VoCFEgeYvfA3FZKkKJrLHFM
	 /A1SYN3R8Ovi4lB3uZb4YNsXs6UrajBtu/OQTXVphtm6GcmPzPOhv59xdO29J+o/M0F5w
	 ZWmX1GveOAkBrfX74bHUVj0kBOB7rhCXMqpke8jACh/jpCkpnFmonUBIou+iyv/K0gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=kzh3tLqJ;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDD3606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 10:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=kzh3tLqJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798539833; bh=ETXPdHkur2soWBO4L/NY3C2DyP0/POKmrjjHRsP/IeM=;
	h=From:To:Cc:Subject:Date;
	b=kzh3tLqJ69W0NMsxJaWrIsM8T46H6EviEYmrpBugwsfjnminNOY0lOamKp5ynBsMO
	 lXJJoHnGmsfz5N40C2T72jXnqKfxW+ipXap7YXyhv/VKKLCVA5WGyECKz1wSTDFss1
	 z4tM5jSkEewV2e/LrUE0PcPeQQUY5bkJ3jVG3tbQ=
Received: from martis.localdomain ([110.178.11.222])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 5F309A55; Tue, 29 Dec 2026 18:23:51 +0800
X-QQ-mid: xmsmtpt1798539831tys1q0i0h
Message-ID: <tencent_47230F33FF6FCDF6AA54307E21996B91C805@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLmyMCnm3AfQZ5IqAkFGK/dkjOmhctmdNIvm9kGVNsfYXDxqtV7U
	 wVAR76r/KrjPkmNr/uQ9AJv/0r9EbNWywKk5J3KRgluBIkcr6SUik2dfTdcKj6/E/EpFdQtfSMXg
	 wJvdVC1GULfuh6F2zPHmpFaqk6JIaOMzBMbKaV0b2TR/rTUK0QpS3m+kVc6N4/T9COYTu0/gvMW8
	 wsAdEq9a/AwOvz8MSh8bWgSfJf6v2nKtcnUbtPmRQrFE5c30AX75rInGShitGto/1HKG19MxceZt
	 sKezvnh0v0xVEKIW6JL+hasyqFOHxoaOEqRKXBPu9bAzH/1QiXYJ+jJuJQFjCboQyuLp1SezIHtw
	 v69nUAbxusCqkf/OzTSANrWgQwndNxkcPvmL6QNruHzZQWQBHoirmARgJ3Vzixmt098/aVlE+DKX
	 wrp7WfV6JASs2OoP+VcBo+hw3gmRZqWu7FKglnOfhJzPXEM3AnfubA92c3dHpLDUct8yKhPz/ghI
	 93DM1je7SLcMG4SX+GVz6i75jmUHGfWRs8uDi77pl1t13VTEJndFK478w3hdjwuZAG1bP3sq3iXY
	 p8gEOlHSn3bhtSlNQQfSCEl+EU3fuhb+ZPIAQxz43xOIRDOGZUrz9DArLmvn3hSbS+4mQM31cltD
	 QZERVQnji9+N/UrMmRi2+q+zf7ddToFX8YB4kOC7rDOZJ+vR0t9bZAfIHIrQfer2F9EULwT/wBtv
	 WobSVLcmxWSvhuk0iCy2EVTFUbHmYblNbnOm9riUCBSbOGIr6Jj2EYr65KXTy2jsqg4puXGwiEml
	 n/SiAouNB9z3B4THpLqroiTBip1O5VMWAf0O8YoDRaGpb3Mr+pydJbM4kRBiOUJC9Pzoff5FCxof
	 Dabo38n2oWMrSTyy1kjjgsRhGvKxlr/oBJgSjgNFr7dBSrrxFMyQ11zc2Wu1cJ/Bqi5fWaXLsnG+
	 YKoOylY4rbVYqdKkMhAHO40q3dfWarnaaNVYkZJBtSU+/GdgHtrJ6NVPgEmsjoRefW9Ymua9SI66
	 95jVxDjky1hMmxZ5c3grWS0hVsnxG7NPl5cFPstGwWdLU6IpfP1uH5F+8gBTbnIqQXbrwJbXj9rh
	 m1JV4Jh+QJcro41vw=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Haoxiang Lin <1328216639@qq.com>
To: linux-rdma@vger.kernel.org, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Shirong Qu <qc_n3ep@outlook.com>, Haoxiang Lin <1328216639@qq.com>
Subject:
 [PATCH rdma-rc v2] RDMA/rxe: check ndev->addr_len before dev_mc_add/del
Date: Tue, 29 Dec 2026 05:23:54 -0500
X-OQ-MSGID: <179853983417.2585952.4753063829464695782@qq.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

rxe_mcast_add() and rxe_mcast_del() allocate a 6-byte stack buffer
ll_addr[ETH_ALEN], populate it with ipv6_eth_mc_map(), and pass it to
dev_mc_add() or dev_mc_del().

However, dev_mc_add() and dev_mc_del() read ndev->addr_len bytes from
the supplied address buffer. When an rxe device is bound to a non-Ethernet
net_device whose hardware address length exceeds ETH_ALEN (for example
ip6tnl0 with addr_len == 16), dev_mc_add() and dev_mc_del() read past the
end of ll_addr on the kernel stack and copy those bytes into the device's
multicast list.

Validate that ndev->addr_len == ETH_ALEN under rtnl_lock() before calling
ipv6_eth_mc_map() and dev_mc_add()/dev_mc_del(), returning -EOPNOTSUPP
otherwise. Also refuse NETDEV_PRE_TYPE_CHANGE in rxe_notify() so a bound
net_device (such as tun/tap via TUNSETLINK) cannot change its link type
and addr_len while attached to an rxe device.

This issue was found via manual code inspection assisted by AI/LLM
analysis and confirmed at runtime in an isolated x86-64 QEMU/KVM VM by
attaching a multicast group on an rxe device bound to ip6tnl0 and
observing the out-of-bounds bytes recorded in /proc/net/dev_mcast.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Co-developed-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Haoxiang Lin <1328216639@qq.com>
---
Changes in v2:
- Hold rtnl_lock() across the ndev->addr_len check and dev_mc_add/del()
  to close the TOCTOU race with TUNSETLINK (pointed out by Sashiko AI
  review).
- Reject NETDEV_PRE_TYPE_CHANGE in rxe_notify() so a bound netdev cannot
  change addr_len after rxe_mcast_add() succeeds.
- Link to v1: https://lore.kernel.org/linux-rdma/tencent_0280C9528B211E7B98027F8AB6B5A518F108@qq.com/

Note: AI assistance was used during problem analysis and draft preparation;
all code changes and commit text were reviewed by the authors.

 drivers/infiniband/sw/rxe/rxe_mcast.c | 17 +++++++++++++++++
 drivers/infiniband/sw/rxe/rxe_net.c   |  7 ++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/sw/rxe/rxe_mcast.c
--- a/drivers/infiniband/sw/rxe/rxe_mcast.c
+++ b/drivers/infiniband/sw/rxe/rxe_mcast.c
@@ -19,6 +19,7 @@
  * mcast packets in the rxe receive path.
  */
 
+#include <linux/rtnetlink.h>
 #include "rxe.h"
 
 /**
@@ -38,9 +39,17 @@ static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
 	if (!ndev)
 		return -ENODEV;
 
+	rtnl_lock();
+	if (ndev->addr_len != ETH_ALEN) {
+		rtnl_unlock();
+		dev_put(ndev);
+		return -EOPNOTSUPP;
+	}
+
 	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
 
 	ret = dev_mc_add(ndev, ll_addr);
+	rtnl_unlock();
 	dev_put(ndev);
 
 	return ret;
@@ -63,9 +72,17 @@ static int rxe_mcast_del(struct rxe_dev *rxe, union ib_gid *mgid)
 	if (!ndev)
 		return -ENODEV;
 
+	rtnl_lock();
+	if (ndev->addr_len != ETH_ALEN) {
+		rtnl_unlock();
+		dev_put(ndev);
+		return -EOPNOTSUPP;
+	}
+
 	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
 
 	ret = dev_mc_del(ndev, ll_addr);
+	rtnl_unlock();
 	dev_put(ndev);
 
 	return ret;
diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/rxe/rxe_net.c
--- a/drivers/infiniband/sw/rxe/rxe_net.c
+++ b/drivers/infiniband/sw/rxe/rxe_net.c
@@ -771,6 +771,7 @@ static int rxe_notify(struct notifier_block *not_blk,
 {
 	struct net_device *ndev = netdev_notifier_info_to_dev(arg);
 	struct rxe_dev *rxe = rxe_get_dev_from_net(ndev);
+	int ret = NOTIFY_OK;
 
 	if (!rxe)
 		return NOTIFY_OK;
@@ -785,7 +786,11 @@ static int rxe_notify(struct notifier_block *not_blk,
 		ib_unregister_device_queued(&rxe->ib_dev);
 		rxe_net_del(&rxe->ib_dev);
 		break;
+	case NETDEV_PRE_TYPE_CHANGE:
+		/* Refuse underlying device to change its type/addr_len. */
+		ret = NOTIFY_BAD;
+		break;
 	case NETDEV_CHANGEMTU:
 		rxe_dbg_dev(rxe, "%s changed mtu to %d\n", ndev->name, ndev->mtu);
 		rxe_set_mtu(rxe, ndev->mtu);
 		break;
@@ -805,7 +810,7 @@ static int rxe_notify(struct notifier_block *not_blk,
 	}
 
 	ib_device_put(&rxe->ib_dev);
-	return NOTIFY_OK;
+	return ret;
 }
 
 static struct notifier_block rxe_net_notifier = {
-- 
2.47.0

