Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644358;
	b=ycg43hEhWI6KqCRhVyy7eM/YL9OiTFpSApFue6eiQIFyZLBvEkSpiG1K94MB/GZAqHR9
	 kvrMWJ6LrOYA4iknQTayyM/cm8SYOkrGbf8AF89T4Kp8q06zzUW3lJWpP3fN3kUxwkIGV
	 m7b+mD9zt3iIpBD3SOiPxNy7kp/iw2iDRBKq+0oG2p5OoA/Chzkjh4rXELIYSqggVJF9Y
	 Aatk0/thcNnf24DYR9tskjeuUatdzwsV80wY8PAtOXsOzX19VMWB4KuU7NERLipu8Nlvf
	 OSLFuXL6IrfmNhUIg19RssPsHZFZQlqfrQRB0u+Z1hFSL4x7ce3eQORtj+5pYZs82pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8EGe61qNF7CmG2uJ7BYqiUSIl5tOW7sILWTGGSutWxo=;
	b=udBO8mA2ulqm7zswkyS7OiwVFBsELr4E+A52esjPh7V2yz4F+5UhIKjqZCq3F2nFxmU1
	 /CZUFvHt7CSUOJQvFnkCYu6Lx7lPr1/hUPw8Y+rvEdDAqTf0M+c8S3rO10verJmZd0LIp
	 D1xWdxATEPzg7dr8DxvRP+kAFM9LE+zPoIt2Q0pnuBcpy1MtbRDmwzSCsHH417fHcBFlD
	 EcmPaGZhXM5vkHmpQvm6A9G85O7oSVdXhs4xSMYJJPkQ3LnCUAt3BdDeOfGrritMYF9kB
	 vYXrZNAKNtFoZVOaCOuk5vSX8f3XD4Fv4zwLSeqBhKUzRBm9GVca1XdKAMS4hxGgO2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ml2A909K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE02606A31D;
	Mon,  7 Dec 2026 11:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ml2A909K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821871F00A15;
	Mon,  7 Dec 2026 11:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644358;
	bh=8EGe61qNF7CmG2uJ7BYqiUSIl5tOW7sILWTGGSutWxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ml2A909KaBSsJIR5+RaZmiy67M9ribU6xzc4o++6lm24Bzd9R0xPcla15rWYV1/cw
	 aXrkjX6jGnufzGrIxGZelns9hHLyzbsUuRcuA9jdpd2NATmWX4WCLqRsADBqO60uM1
	 nZ3BuR/PlOMckf3iu8ZfiH0GA1uiz5/n3h18xN+C2uzt/w5XqI54oz1eEUsLaXKJa1
	 nRSDnwuA3uwNMpEfHyY+AGcf6+J0mPNdCFllmg9gPDf+IpTc1XLkbWTzQVBuE0LejH
	 x8Avg4+zyLHCcfd4e+LUVmAjpE+H4yVbt3rz3u/AkRKB0CE7lQleef9/BwSApT2HGo
	 7ZGXPZb/AQZ4g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Cheng Xu <chengyou@linux.alibaba.com>,
	Kai Shen <kaishen@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Bernard Metzler <bernard.metzler@linux.dev>,
	Wei Yongjun <weiyongjun1@huawei.com>,
	Yang Li <yang.lee@linux.alibaba.com>,
	linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] RDMA/erdma: Reserve QP XArray slot before publishing QP
Date: Mon,  7 Dec 2026 11:51:04 +0000
Message-ID: <20261207115153.2995616-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207115153.2995616-1-lee@kernel.org>
References: <20261207115153.2995616-1-lee@kernel.org>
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

erdma_create_qp() publishes the QP pointer in dev->qp_xa before
initialising the queue resources, delayed work, spinlock, and hardware
QP.  Concurrent callers of erdma_qp_get_by_qpn() can obtain a reference
to the half-initialised QP and trigger a use-after-free if a later step
fails and erases the XArray slot without waiting for active references.

Reserve the QPN slot with a NULL (XA_ZERO_ENTRY) placeholder, initialise
qp->lock before create_qp_cmd(), and publish qp into dev->qp_xa only
after creation succeeds.

Fixes: 155055771704 ("RDMA/erdma: Add verbs implementation")
Closes: https://sashiko.dev/#/bug/linux-83e9972d-bce3-4d00-8044-acebffa7e8cc
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/infiniband/hw/erdma/erdma_verbs.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/infiniband/hw/erdma/erdma_verbs.c b/drivers/infiniband/hw/erdma/erdma_verbs.c
index 8f2d28422a37..04e44d031c56 100644
--- a/drivers/infiniband/hw/erdma/erdma_verbs.c
+++ b/drivers/infiniband/hw/erdma/erdma_verbs.c
@@ -1067,7 +1067,6 @@ int erdma_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attrs,
 		udata, struct erdma_ucontext, ibucontext);
 	struct erdma_ureq_create_qp ureq;
 	struct erdma_uresp_create_qp uresp = {};
-	void *old_entry;
 	int ret = 0;
 
 	ret = erdma_qp_validate_cap(dev, attrs);
@@ -1088,13 +1087,11 @@ int erdma_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attrs,
 	init_completion(&qp->safe_free);
 
 	if (qp->ibqp.qp_type == IB_QPT_GSI) {
-		old_entry = xa_store_irq(&dev->qp_xa, 1, qp, GFP_KERNEL);
-		if (xa_is_err(old_entry))
-			ret = xa_err(old_entry);
-		else
+		ret = xa_insert_irq(&dev->qp_xa, 1, NULL, GFP_KERNEL);
+		if (!ret)
 			qp->ibqp.qp_num = 1;
 	} else {
-		ret = xa_alloc_cyclic_irq(&dev->qp_xa, &qp->ibqp.qp_num, qp,
+		ret = xa_alloc_cyclic_irq(&dev->qp_xa, &qp->ibqp.qp_num, NULL,
 					  XA_LIMIT(1, dev->attrs.max_qp - 1),
 					  &dev->next_alloc_qpn, GFP_KERNEL);
 	}
@@ -1141,12 +1138,13 @@ int erdma_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attrs,
 		qp->attrs.rocev2.state = ERDMA_QPS_ROCEV2_RESET;
 
 	INIT_DELAYED_WORK(&qp->reflush_dwork, erdma_flush_worker);
+	spin_lock_init(&qp->lock);
 
 	ret = create_qp_cmd(uctx, qp);
 	if (ret)
 		goto err_out_cmd;
 
-	spin_lock_init(&qp->lock);
+	xa_store_irq(&dev->qp_xa, QP_ID(qp), qp, GFP_KERNEL);
 
 	return 0;
 
-- 
2.56.1.915.g69d5ec7298-goog

