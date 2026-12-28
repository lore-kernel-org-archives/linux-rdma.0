Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798417609;
	b=hLS8cABdbyB6HFWYv0cIul09/URabOZ0o1AxCjBA3yG5jQ1wKmrbBa4sSlLyaKPv3bw2
	 ZOIa55U4DYvZ6b1myLuFQgqmcu8rp48uz8lSdqPdXQ8jOpjpXo/JpzzXcDf84Pu1h6hBZ
	 VRJIZZ/QsC1mX6GOIaCXjdDmbhKZiK92nwQ8tPQ45AwsC5l4foV4kKFGSjcZcKSjLMuVg
	 6J5R81Chzq31952Zk5jm17ewQ/WUJ13MTzCx7/9uadtPG4d3RT3AdHLobs46QHfRa+ahr
	 GsnRL8v44CJ06CCTMUCC8UowKYFulnPsUrNmsTFiFbVtrZLUdoYWjMbPsAc8ZCYDkDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798417609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FPJIR1oxeiwEa6LDlVWQgOeVKXjEh9aP+1as7oQV4pE=;
	b=LWi348FNHDz9dsGVFOoK10isMAG+1m2DhH9cWW8PE6EMyUawVZXufEuvTmEzJdWvKmos
	 WY1oSQxYWAWEcl5BCSp2YfJb4pcyV5HU22BE71YeoTXqaEFdRgBTMMOy6Hnox0gg6sxMc
	 1cPRiUk/MZhGEJjfo1yXqYHJeo8eZADHNzUDyYllhQi6rSSYC6k7qaq82A5+Pr4pdPrT/
	 /7tb0eKIPVIXaeLETexvEz54y2ECJkTW+kbfLZb24Nf/olx26SaQtFdWLY+aX/04Nyiaq
	 GT4RIY2vge6AvzDgka6hYMDLBUa185VJ0+qho1ZE7y85NM0yvuBfNQMvN/WnRPNQ1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uweKyrGp;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F42606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 00:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uweKyrGp
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce46f965939so450774a12.2
        for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 16:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798417609; x=1799022409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPJIR1oxeiwEa6LDlVWQgOeVKXjEh9aP+1as7oQV4pE=;
        b=uweKyrGp3WV400syQOjgvGRCJgnT5jz083goCQDBJP5TmwgermdKpGA4ZxoHiFbhZL
         PPYm2AGqZCv6vi2zn6qeznMU/IFxq6P00olBSI60P79zBsYRb2nPKXBORkp8dF9m7ROb
         /zGMUHRvsycDfVbiHfJLpNQQ29wWddPkGfyeFpXEWLJTcQColfddTFWk1cCXvkf8yAsQ
         jKPf22H6PxHIzGALJbWRI4x6dzAjAnT65ChgYAP+yrdO+wFPYLr2FsUt1gm14nv7dHFe
         4RPvkrKJ+rjpyzyRcY/XsI5DEXr4whqn6FLQT/+ma3F69WO2g4Z8s+4Vs9TYv/wSwb0W
         98BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798417609; x=1799022409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPJIR1oxeiwEa6LDlVWQgOeVKXjEh9aP+1as7oQV4pE=;
        b=vkBgxcB20d/38YXsa1EoFjBPzTj3jW9QjtfFykq+DUitmz95+S7LmZkwL65A2EwpU7
         2scN6cS/vX2CQWM6Vjzd6/0uV3WHIjIlOhKPdRegb/kaxNbXy+Js49Jt74fzqotJMcCW
         sXgHOnDDKb8jQ6Hap+UZdp1RvsSyrAxZS2i1E7dgyMsAMyqgrq+rIy7PxqpiB/qJ/VCz
         zGrSsiz82jTjgbu7twYepPvz1o+9vuqUjIQ38u10u8tf9PgCor1O5OMF9oD55EyJ9aCr
         rPyjbRQSckzkYwfoowB77vMG06PufalPW8LzbV9wGFvFNKG9MtFUlrwEQfiYQIl7beUj
         exIQ==
X-Gm-Message-State: AB4q+uFxbTG1mLGQkjNqcqpHQymwIhqR07yvRDqU4DaRD3f7CcGa7qzY
	M5ySzsqg4bZjcfQHKSydVDu0QJHHWuPj94aJ8dfeMm6Cva68HOsFvOQU
X-Gm-Gg: AZFdTZfzRLbG7LU8L9TlCud4QgpM0c7S9bc/Iv77SSi7IfkWknkYGBLJCCpoCZXrJCl
	pmms3VKApZtSBEz6NTatt65f9kt8n4i0zoQkcz4NFOtjVWV8r+BRYGcSXrd7t8YglfmUAx3hwVs
	zN0/vpmEf+d4uSGbPlxprZDCfA9nauMMwp8cXiCHaFqV3IDUY7SypIbilju7x4sl5Ko78k5i1Zv
	0AqLRviJngNaSbsrkofBD2ICw/1ohiUGbkTFp8ZfKpFtp/q9+Z3WWPsZz0C5/lwUHgcf5ewJ3Ik
	BY54+MyJbRazMW1XYphypxD4qMhu7xgE5ZbWCl8oimWK4BYpanx/bRPRr9V4KntyPM6eKGnYPCg
	JhrEqm9X/Ay4r8XmMVmkyH02GGLGAUgs5PCLt1BSdNdiOq++z2BORURRtIp0NbkrtlDO62/KXrx
	BE4/cUgEZoTNXIbxysHy4D+UfDylJVhmSQ+SXxwdW5Sg1HO9GMOp34wYls1QS1y7ds6D/pPMjre
	hv5PLilCKX/5EyMlYVdJMXnN5kVuai/IxCwfKvGaBqQ8PGK9r12OSU8JB78UTav5vagk07mxhF1
	ogmr2XubG9D5eA/Nm97WHD0hPsHGLYnN0T9K4ufrkQDBHpbG8Cz19ObLVr4Zai8BlLVtZjnKH4j
	mEYjtLeyvAlWP5boOepADV+pp/w5x0VX6oQjV1fu1CVtB2ZXLZH3JBq8J
X-Received: by 2002:a17:90b:3990:b0:3b9:5cdf:685c with SMTP id 98e67ed59e1d1-3bbbb7ccf69mr14942885a91.66.1798417608771;
        Sun, 27 Dec 2026 16:26:48 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm29666162a91.1.2026.12.27.16.26.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 16:26:48 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-next] RDMA/cma: Honor the initiator's IP route MTU for RoCEv2
Date: Sun, 27 Dec 2026 16:26:44 -0800
Message-Id: <20261228002644.31915-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yifan Feng <yifan.feng@bytedance.com>

cma_resolve_iboe_route() derives the initiator's path MTU from the netdev
MTU. A lower IP route MTU can make its RC QP send RoCEv2 packets larger
than that route permits. With soft RoCE such packets are not fragmented
and are dropped on the way out, so transfers time out.

Save the resolved route MTU in rdma_dev_addr and use it for a RoCEv2 path
record when it is lower than the netdev MTU and still fits a RoCEv2 MTU.
Keep the netdev MTU for RoCEv1, whose packets do not follow IP routes, and
for a route too small for any RoCEv2 MTU, which would otherwise fail
rdma_resolve_route(). Clear the saved value when address resolution starts,
so that a resolution without an IP route lookup cannot reuse an older one.

RoCE hardware drivers do not consult the route MTU, so a hardware
connection over such a route can work today and now gets the lower path
MTU. For IPv6 that includes the interface's IPv6 MTU
(net.ipv6.conf.<dev>.mtu, which a router advertisement can set) when it is
below the netdev MTU.

One setup that can work today fails with this change: ocrdma rejects a
path MTU below IB_MTU_512 in ocrdma_set_qp_params(), and a route MTU of
352 to 607 bytes on the initiator now gives IB_MTU_256. Such a connection
fails when the ocrdma QP is moved to RTR, whether ocrdma is the initiator
or the responder.

Fixes: c865f24628b9 ("IB/core: Add rdma_network_type to wc")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested with rxe over veth in QEMU (x86-64, KVM), for-next with and without
this patch. Timed out before and completed after: a 900-byte rping over an
IPv4 route MTU of 600 or 700, over an IPv6 route MTU of 600 and over a path
MTU of 800 learned from a router's ICMP message, and 3000 bytes on a
9000-byte netdev over a route MTU of 1500 or an interface IPv6 MTU of 1500.
Completed before and after, now with path MTU 512 instead of 1024: a route
MTU of 1083, 1084 and 1119. Unchanged: an ordinary route, a route MTU not
below the netdev MTU or below 352, and a local or zero destination. A
RoCEv1-only device (rxe changed for the test) keeps the netdev MTU.
Not fixed: a lower route MTU on the passive side only, and the first
connection over a path whose lower MTU is not learned yet; it times out as
before and leaves the route exception that later connections use until it
expires.
Not tested on RoCE hardware; the ocrdma case is from reading the driver,
the only one found that checks for a path MTU below 512.
If that case is not acceptable, the change can stop at IB_MTU_512, which
leaves a route MTU of 352 to 607 unfixed.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/addr.c | 1 +
 drivers/infiniband/core/cma.c  | 8 ++++++++
 include/rdma/ib_addr.h         | 1 +
 3 files changed, 10 insertions(+)

diff --git a/drivers/infiniband/core/addr.c b/drivers/infiniband/core/addr.c
index bdaa3eb83bcc..26160713c181 100644
--- a/drivers/infiniband/core/addr.c
+++ b/drivers/infiniband/core/addr.c
@@ -572,6 +572,7 @@ static int addr_resolve(struct sockaddr *src_in,
 		rcu_read_unlock();
 		goto done;
 	}
+	addr->mtu = dst_mtu(dst);
 	ret = rdma_set_src_addr_rcu(addr, dst_in, dst);
 	rcu_read_unlock();
 
diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a8723848dc83..b15f771d7abf 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -3299,6 +3299,7 @@ static int cma_resolve_iboe_route(struct rdma_id_private *id_priv)
 	struct rdma_route *route = &id_priv->id.route;
 	struct rdma_addr *addr = &route->addr;
 	struct cma_work *work;
+	enum ib_mtu mtu;
 	int ret;
 	struct net_device *ndev;
 
@@ -3344,6 +3345,12 @@ static int cma_resolve_iboe_route(struct rdma_id_private *id_priv)
 	route->path_rec->sl = iboe_tos_to_sl(ndev, tos);
 	route->path_rec->traffic_class = tos;
 	route->path_rec->mtu = iboe_get_mtu(ndev->mtu);
+	if (route->path_rec->rec_type == SA_PATH_REC_TYPE_ROCE_V2 &&
+	    addr->dev_addr.mtu < ndev->mtu) {
+		mtu = iboe_get_mtu(addr->dev_addr.mtu);
+		if (mtu)
+			route->path_rec->mtu = mtu;
+	}
 	route->path_rec->rate_selector = IB_SA_EQ;
 	route->path_rec->rate = IB_RATE_PORT_CURRENT;
 	dev_put(ndev);
@@ -4144,6 +4151,7 @@ int rdma_resolve_addr(struct rdma_cm_id *id, struct sockaddr *src_addr,
 	ret = resolve_prepare_src(id_priv, src_addr, dst_addr);
 	if (ret)
 		return ret;
+	id->route.addr.dev_addr.mtu = 0;
 
 	if (cma_any_addr(dst_addr)) {
 		ret = cma_resolve_loopback(id_priv);
diff --git a/include/rdma/ib_addr.h b/include/rdma/ib_addr.h
index 811a0f11d0db..a135e43b726f 100644
--- a/include/rdma/ib_addr.h
+++ b/include/rdma/ib_addr.h
@@ -44,6 +44,7 @@ struct rdma_dev_addr {
 	const struct ib_gid_attr *sgid_attr;
 	enum rdma_network_type network;
 	int hoplimit;
+	u32 mtu;
 };
 
 /**

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

