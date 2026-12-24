Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121944;
	b=FcFvlxrKOSckd1tN0NcsXggpYLcXGrgZbR8jxtLNME81PpBb4NSbTHBhbbM/6hfBPMgQ
	 425IEa2vFlJv7rEuD68/y1lpqczxvWmaggQi5q35W4jBfmVWrCDfJxMkqhqkCOeJJ2k7w
	 b3+D/6jjdWfRVQsHQdRz6UJ/dtKsxNjCWwddUmC4Jv7lGmMeX4Uy66/P1QiSPyVVEAfkh
	 +hHSzcGagBa1pB2dkbvY9fSK0RRiFDRDaJhJgdFFr2V+Fmc69HDRb0FQ1s78RfjQn196A
	 ZXkm29eYe/dcA+UjFoeGX3VLJO4PsEV9/k0mU1hwXVgBuNYyXJtfCWXUd8cYqjztJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121944;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=7aUBOZklF2gUSNxbTBDwurPSvfl2vPjKy9uhsD+2flQ=;
	b=4MNUYyBVbTAGoO4tqYgL+tnElhpESuEnmXbUGxZd+tlUXqYOEJbOvvzcB7bkrgTuLpbs
	 1W5YLAtuc6eU9OOfHc1DxVcY2j/3WaR9Lw+BuoGPK+QB4fr9DvTovgfojQsYHSNopUVGM
	 zplyE0VLH8dwfN0qfA2HkNMYSMZw17q37XeDrBMfLFxeLcNQCWEDfBAu9vmX8TP2CDFo7
	 Ro2LoYWC3z3vaQfuA9ggeDuVpjQlnyNLbL2xP2y9md96BtmJpMYktTtX3+rPdIpdTRmtE
	 n55BK4qoxBFgCBEWpTL+S8E8/UTxaqaVNhBTPkZD9+8CmUcc8etBiBUXXnYEGaOBzUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=DCCUt0rJ;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E504606A68C;
	Thu, 24 Dec 2026 14:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E504606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=DCCUt0rJ
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722467d64;
	Thu, 24 Dec 2026 22:18:58 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: dennis.dalessandro@cornelisnetworks.com,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] IB/hfi1: Fix TX ring memory leak on queue initialization failure
Date: Thu, 24 Dec 2026 22:18:57 +0800
Message-ID: <20261224141857.1265719-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2a86b5ecb03a1kunmb255cbc71d69da
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTEMdVhpDSkxMTBpLTEhIHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=DCCUt0rJt756bKwscUd6XX55hopEYStNMIhmJTZKYiRNXmNhIz+0cnbS+O3gLlqjcohHYo8LsjjK3u/quHmP1MFNtXbcDmtFetKlAcdFv3OR1ZjcsxiFzWyApV64h2BvcxrwFiBVofODMYKg7HxotXGm5Yefm5p5LNKUy0+Y3hk=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=7aUBOZklF2gUSNxbTBDwurPSvfl2vPjKy9uhsD+2flQ=;
	h=date:mime-version:subject:message-id:from;

In hfi1_ipoib_txreq_init(), the free_txqs error path starts unwinding at
i - 1, skipping the queue whose sdma_hdr allocation failed and leaking
its tx_ring.items buffer along with any sdma_hdr entries already
allocated for that queue.

Register TX NAPI before allocating the ring buffer so netif_napi_del()
applies uniformly to the failing queue, start the rollback loop at the
current queue index i, and skip the sdma_hdr walk when tx_ring.items
allocation itself failed.

Fixes: c874ad879c2f ("IB/hifi1: add a null check of kzalloc_node in hfi1_ipoib_txreq_init")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Reuse the existing free_txqs loop starting at index i instead of
  adding a separate free_tx_ring cleanup loop, as suggested by Leon
  Romanovsky, while registering NAPI ahead of the allocations and
  guarding against NULL tx_ring->items.

 drivers/infiniband/hw/hfi1/ipoib_tx.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/hw/hfi1/ipoib_tx.c b/drivers/infiniband/hw/hfi1/ipoib_tx.c
index 8b9cc55db59d..6f7319f50256 100644
--- a/drivers/infiniband/hw/hfi1/ipoib_tx.c
+++ b/drivers/infiniband/hw/hfi1/ipoib_tx.c
@@ -727,6 +727,7 @@ int hfi1_ipoib_txreq_init(struct hfi1_ipoib_dev_priv *priv)
 
 		netdev_queue_numa_node_write(netdev_get_tx_queue(dev, i),
 					     priv->dd->node);
+		netif_napi_add_tx(dev, &txq->napi, hfi1_ipoib_poll_tx_ring);
 
 		txq->tx_ring.items =
 			kvzalloc_node(array_size(tx_ring_size, tx_item_size),
@@ -745,18 +746,18 @@ int hfi1_ipoib_txreq_init(struct hfi1_ipoib_dev_priv *priv)
 			if (!hfi1_txreq_from_idx(tx_ring, j)->sdma_hdr)
 				goto free_txqs;
 		}
-
-		netif_napi_add_tx(dev, &txq->napi, hfi1_ipoib_poll_tx_ring);
 	}
 
 	return 0;
 
 free_txqs:
-	for (i--; i >= 0; i--) {
+	for (; i >= 0; i--) {
 		struct hfi1_ipoib_txq *txq = &priv->txqs[i];
 
 		netif_napi_del(&txq->napi);
 		tx_ring = &txq->tx_ring;
+		if (!tx_ring->items)
+			continue;
 		for (j = 0; j < tx_ring_size; j++)
 			kfree(hfi1_txreq_from_idx(tx_ring, j)->sdma_hdr);
 		kvfree(tx_ring->items);

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

