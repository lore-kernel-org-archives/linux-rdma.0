Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117204;
	b=pvHwQ4uoslo9VR89syeucNMc4oVNUdTbkClzhSFKp6TJz3SNYtWlLm92eGw4ZPseGXqF
	 TiPB7IuIaP+pfUBn40oND0ZDrkZiT82n9R9bUPFiD3WbSM+ZYyZIE3nhhBjMvnxjePvLd
	 cVKmfSEhO41XmmQXbzGo5dR4nxaD6UvwGRWtXJ3tEqBssCWmNQJ67eg/8H0MAoSuUngXA
	 FMmWlBAAUdHo77t9yMoYVMvfYVjUcL7pWrX2xZFouvktO6cCVIGFK7lI0bkYJ1irk5V1d
	 p42jkrboswprf3FJcEgpd7zL+5B/GqnN6svG/23+058XqaTh17KucI5CMsAwgH5r1Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G5HwGLSvqzm7wAAT/CB5O3dbLWZlOReWP4FMVuMPsfI=;
	b=EXG6rR2+aXcvHkN3J6T1K59cu6rhJCM4qjSqfxHJCxbcfl0GkQ+oLm8LIFTo6goPB+xh
	 06cPj8d5lCg4B5KWfinfw18fS2nO1ZbBHn8keUYgnTlbAdL7qUPLp/Spss5UtlaYtscFT
	 iaUn0LSUbojmxViEgcdPfYwIrSkugbCi40pge86j0qY0XjYlHam3fxyUUz2pqrP3qcjAG
	 WWWbVVlrX5GgbCgG0BXFSIMklVLwG0T2l0oZ4lGomS29cjMAVBENHFYNXdeh8R/E14sD6
	 3tokRJEwILd5HVrh0kDESApxEcQWJjiG+RPIl14DV2q22LI1G4y+eucjN4zxrromx/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Igoao2VW;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3621606A320
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 13:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3621606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Igoao2VW
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b921bd4c31so21567287b3.2
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 05:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798117203; x=1798722003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G5HwGLSvqzm7wAAT/CB5O3dbLWZlOReWP4FMVuMPsfI=;
        b=Igoao2VWtb13x0hx4cOttgoX5tgKJ+qJPubweZBfJI2oIxialMxVJ1EMrju/QzQCGD
         6moCdt4YGZhXCGgB0yghrpGY7vjDXFGfTPHALwexnMwdNlCwEhmdJgWXWjZtyErMfxnI
         OOGaMiyUGBzG4TtQNrYf/yNG+tBgOEDXY4QuDT+clIYSmLHWG3OVYW4JEb31is6Vkxw5
         W50PpfP8YlOi6pke0ZgPWpFTrFNsmjRHowgGuvVBP0YlExwZFlGUWWs8CoCSfx6KK4sv
         AnoIApS9BOFbLi9MGQjFKsvidL2GFzpdMuru6fr+U+1XHGoU80mbIqT0qAAOBQpA782/
         AbzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117203; x=1798722003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5HwGLSvqzm7wAAT/CB5O3dbLWZlOReWP4FMVuMPsfI=;
        b=IMJluI3a93Jg0KM2ZZZCZMU4YmpnZOIjfMWNqLIt6ystaWaobCFj7Y3VCG5H1rkL9z
         tJJ/2BH/N73PhAyCdzQejBiAt5iP4XN+METWt7eXNqcXr2ZoE5MoiGlMrTlW5iQIjzk3
         50iA3dHRvRYWMttLXO2ooUnIdZi9VWB7ly0c1wvUP+SoKJfHtOGBMxkbC5xn/OqYSzhx
         IO+j5q2UY9xq/upql1Oh8RvMjsg6xYPeEUphU8m3WBtNNPkzFjoxOxhhwRsRl/AlkuYj
         Pn+SB9rUtc7x6v84A6s26fA5HWsmDRwzWn08drMFTM07K6YG7lIW/O4ee2ZNxDkv07mf
         QwOg==
X-Forwarded-Encrypted: i=1; AL+hErEzDVT1LQ9wajFpenQ0pBhLTw01inWUQUD9QnBCdbW3IhTSbHDignpo2bg69VzrSIiShNb2Q2AmjinM@vger.kernel.org
X-Gm-Message-State: AB4q+uH3esFG24OX9lK+dQnDskKMLJSKTyYRzAHkQdCp4m/ANGaNslAP
	EMEpNQr6yh1JByMZWinhYxF7rH4nT+zVMzxalLziz+VrQ1JKkmn9FuGG
X-Gm-Gg: AZFdTZdGeLKmkDj4mEKxccgi9LKyGdkIk5oWuAzfMu2pq6pCZTjeQk7FW9HSItP4AOK
	b8GJMpoEzcL/vnFC8GfWcHFMGWmY5icqicH7W1603xtsJJ8Cy7slwDjOeC35FYwxzfYAQGtOgFf
	VF4S9DIUe9ZfaMNs9elIZjNgGi6zOX1Z8ixUxu6zCN4tyUqWckUx+nF5BrXPeS+4angi2EEsaxi
	De3S+Kc6pvDQtD/+mQQTlenbuZz2u9U/qsjPjlIETitnsoxrA9FM50sh6YFfQPw3vG2put0NSnN
	8b9ErcQRnXyNVAbkS5WvurA73dWaPGo2psAiJv62V7iUcYJ/zsWA86iqYNyA1BeKHvEXjh5nK04
	KvyYLKB/ejpN86EdFD6l6LQqWBQda/JFwdmBM63YGF5EK+tfKpV5AEVn9EdTZV/c9ICvO8oFcmC
	BC9BKSs/kF6wZ1DcEHqS8CfvZYYwR8hMbjL6JBpDKoDS9k9wwIEgtNVOvdLezkHib1ygyxBehvO
	8blCaOSea8u8bVfzgFRfE3ni/s9WcfzLsP3tQC2xxXd0nf2bbJ14flJDqumBU/b4R7PD1ZKAZkx
	6gkGopEDEZy/4Xnzc1iv2PtgO06Uuf1jB9mGz4nUJ5H/nLUWNZIa5vhpXrl3OKZ2sP20KOZRAC6
	mEw==
X-Received: by 2002:a05:690c:a846:10b0:8b7:cdd3:c691 with SMTP id 00721157ae682-8b9192abc0cmr23496037b3.36.1798117202646;
        Thu, 24 Dec 2026 05:00:02 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b90d8e01cdsm46266437b3.30.2026.12.24.04.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:00:01 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/rxe: fix rxe_mcg double destroy race in rxe_attach_mcast()
Date: Thu, 24 Dec 2026 21:59:32 +0900
Message-Id: <20261224125932.2712512-1-jdoh.kernel@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Two threads can execute rxe_attach_mcast() concurrently on the same
mcg object. If both of them fail in rxe_attach_mcg(), mcg->qp_num is never
incremented and stays zero. Each thread then passes the
atomic_read(&mcg->qp_num) == 0 check and calls rxe_destroy_mcg().

rxe_destroy_mcg() removes the mcg from the red-black tree and drops the
tree's reference under mcg_lock. However, the function itself is called by
each thread, without checking if the mcg is already removed by the other
thread. This can trigger an over-put of the mcg's refcount, which can lead
to a use-after-free bug.

Reproduced under KASAN on QEMU with fault injection in rxe_attach_mcg():

  BUG: KASAN: slab-use-after-free in refcount_warn_saturate+0xf0/0x110
  Write of size 4 at addr ffff88802134d798 by task c2_race/9840
  Call Trace:
   <TASK>
   refcount_warn_saturate+0xf0/0x110
   rxe_attach_mcast+0x71c/0xf40
   ? __pfx_rxe_attach_mcast+0x10/0x10
   ? kasan_save_track+0x14/0x40
   ? __kasan_kmalloc+0xaa/0xb0
   ? __kmalloc_cache_noprof+0x2f2/0x720
   ib_attach_mcast+0x269/0x320
   ib_uverbs_attach_mcast+0x41d/0x630
   ? __pfx_ib_uverbs_attach_mcast+0x10/0x10
   ib_uverbs_write+0xad0/0xfe0
   </TASK>

  Allocated by task 9840:
   __kmalloc_cache_noprof+0x2f2/0x720
   rxe_attach_mcast+0x7cf/0xf40
   ib_attach_mcast+0x269/0x320
   ib_uverbs_attach_mcast+0x41d/0x630
   ib_uverbs_write+0xad0/0xfe0
   vfs_write+0x2b1/0x1140
   ksys_write+0x1ef/0x240
   do_syscall_64+0x132/0x7c0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  Freed by task 9840:
   kfree+0x2d0/0x6b0
   __rxe_destroy_mcg+0xb7/0xe0
   rxe_attach_mcast+0x473/0xf40
   ib_attach_mcast+0x269/0x320
   ib_uverbs_attach_mcast+0x41d/0x630
   ib_uverbs_write+0xad0/0xfe0
   vfs_write+0x2b1/0x1140
   ksys_write+0x1ef/0x240
   do_syscall_64+0x132/0x7c0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  ==================================================================
  refcount_t: underflow; use-after-free.

Fix this by
- Clear the node (RB_CLEAR_NODE) after removing it from the tree.
- Skip the removal and the refcount put if the node is already cleared
  (RB_EMPTY_NODE).

Fixes: 8a0a5fe0c462 ("RDMA/rxe: Replace pool key by rxe->mcg_tree")
Cc: stable@vger.kernel.org
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
 drivers/infiniband/sw/rxe/rxe_mcast.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/sw/rxe/rxe_mcast.c
index 5ca9211ab33b..8e426db07408 100644
--- a/drivers/infiniband/sw/rxe/rxe_mcast.c
+++ b/drivers/infiniband/sw/rxe/rxe_mcast.c
@@ -110,6 +110,7 @@ static void __rxe_insert_mcg(struct rxe_mcg *mcg)
 static void __rxe_remove_mcg(struct rxe_mcg *mcg)
 {
 	rb_erase(&mcg->node, &mcg->rxe->mcg_tree);
+	RB_CLEAR_NODE(&mcg->node);
 }
 
 /**
@@ -297,6 +298,10 @@ static void __rxe_destroy_mcg(struct rxe_mcg *mcg)
 {
 	struct rxe_dev *rxe = mcg->rxe;
 
+	/* check if someone else has removed this mcg */
+	if (RB_EMPTY_NODE(&mcg->node))
+		return;
+
 	/* remove mcg from red-black tree then drop ref */
 	__rxe_remove_mcg(mcg);
 	kref_put(&mcg->ref_cnt, rxe_cleanup_mcg);
-- 
2.34.1

