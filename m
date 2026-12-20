Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764466;
	b=bNjYBvMw0g1xzbpC32UmwK5P6+nPnZq0X+4nBVJlHpJDpl2aeHbkVP58PnegeAc7UJxP
	 1KnNBCNdbs6+LFayjm8cPUkiU96WzUeNZYXH0Icjzdmzp3oB7osQ+4+Afv7d7LpcUCI0p
	 ++X0qGZG+Pma5ID1hMcQnmTF33EKPBqhZxJzc/WT+4PvIz33yPFgifl6U2l0mwUFiwbgP
	 +tRGlHbvoxuGu86I56/2Vl5s/6f5JWwAoegpiQfoGsM9rvWAGqO08KLdHqeD4gh2Qv7Fn
	 /72xuJBTs+mAaCGuV/XJnwlusjyBEcrsdW4Xw6fMqKJUQLyJ3XM7nN5MvAA5aPnYRMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uwgAzVura0ubmubWJtqQcCPwHmnm6UFO3eUOpWCvl+I=;
	b=pABjOBZ2cl9r28RF0a+SrOiNm/CbKA8sHGP/wLlwuYJ9P/b7jORLThrvSzs/AS8DgfoP
	 q3LhmzIJX1VoOgTp4qD8h3KsQiDAE7YiGZsu7eImRicQI/Zej5fVBZSuoKXfdnAYmtcSe
	 Nbxr3D8ljRsONBC1GYk5PK0/ZC2NBe38WukJ0goUjNVErJzcBPiHjPKToGr/trltKCF9J
	 am26FsGCtG+dfcm8UUySnbdfqG3MBmVG96JqJXMGf0nZcF8yUOI1crYMaL33KHQJEpVtt
	 5cf0JHFaTer8Tpijk0lLtqmuiH84pto/Ounz4yqn1+tQxMyTbSb1VTrR0/GgJUSeh8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUNhCFVu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73179606A332
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 11:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUNhCFVu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17761F000DC;
	Sun, 20 Dec 2026 11:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764466;
	bh=uwgAzVura0ubmubWJtqQcCPwHmnm6UFO3eUOpWCvl+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HUNhCFVuZaJCksJ4vesbJJB25TdIPAunKTJpdQZCw1A+2aKAZaXZU1mahuRs3uTBN
	 RVVOJ3MG9QxUJfuxRfXOzFaNNb7jp2AddY7Zxruhu62i8hZ/QSbonddf/yW2+BdbUM
	 rik4Zno99lmeTOFjzqoR4vN10c+gojHESmp1DoqCT4a1u/5zQK19bVtx+/LNumUf2U
	 nCdAar91l2kM/NfjjQcT4gGuh5jr37y+GnjrT5JHfGSe9Glel8thicH3CLKgyvbD1a
	 VPEaHeSRip4iMsHKjNCWY5LLL5S+zcwBcIXcAQAVgF+sX87U3ukRFh/hPq6O4rK3rl
	 m/ChD6MLD+3og==
From: Geliang Tang <geliang@kernel.org>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Bernard Metzler <bernard.metzler@linux.dev>
Cc: Geliang Tang <geliang@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: [PATCH rdma-next 1/3] RDMA/rxe: create device and QP socket in the netdev netns
Date: Sun, 20 Dec 2026 19:00:41 +0800
Message-ID: <88d759024e0240e65687c7087ee5403c486e3409.1797764032.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797764032.git.geliang@kernel.org>
References: <cover.1797764032.git.geliang@kernel.org>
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

rxe allocates the IB device in init_net, ignoring the netdev namespace.
It also creates the QP send socket in init_net, not in the device
namespace.

In ib_alloc_device_with_net(), allocate the device in the netdev
namespace. In rdma_dev_net(), create the QP send socket in the device
namespace.

Signed-off-by: Geliang Tang <geliang@kernel.org>
---
 drivers/infiniband/sw/rxe/rxe_net.c | 2 +-
 drivers/infiniband/sw/rxe/rxe_qp.c  | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/rxe/rxe_net.c
index c572cda8fe18..63d84fd57f25 100644
--- a/drivers/infiniband/sw/rxe/rxe_net.c
+++ b/drivers/infiniband/sw/rxe/rxe_net.c
@@ -650,7 +650,7 @@ int rxe_net_add(const char *ibdev_name, struct net_device *ndev)
 	int err;
 	struct rxe_dev *rxe = NULL;
 
-	rxe = ib_alloc_device(rxe_dev, ib_dev);
+	rxe = ib_alloc_device_with_net(rxe_dev, ib_dev, dev_net(ndev));
 	if (!rxe)
 		return -ENOMEM;
 
diff --git a/drivers/infiniband/sw/rxe/rxe_qp.c b/drivers/infiniband/sw/rxe/rxe_qp.c
index fea55bc3b0cb..ccb49a73b79b 100644
--- a/drivers/infiniband/sw/rxe/rxe_qp.c
+++ b/drivers/infiniband/sw/rxe/rxe_qp.c
@@ -290,7 +290,8 @@ static int rxe_qp_init_req(struct rxe_dev *rxe, struct rxe_qp *qp,
 	/* if we don't finish qp create make sure queue is valid */
 	skb_queue_head_init(&qp->req_pkts);
 
-	err = sock_create_kern(&init_net, AF_INET, SOCK_DGRAM, 0, &qp->sk);
+	err = sock_create_kern(rdma_dev_net(&rxe->ib_dev), AF_INET, SOCK_DGRAM,
+			       0, &qp->sk);
 	if (err < 0)
 		return err;
 	rxe_reclassify_send_socket(qp->sk);
-- 
2.55.0

