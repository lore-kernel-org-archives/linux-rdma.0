Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644339;
	b=3S0YMo3kFZXKTfnmK7qWK8zb64n9UK3ApU92F7ROsAIFATaZaqJ2SMJXwnilRbXbMmm/
	 GH7ROVJwFbvhyziQkeztg9EarmR927/d4Uszly5Dq9cNOBVfkH6GPq1qn4JWM3gAqE2re
	 bkDgHhILlsV3s/TGFq2UQ67gJPmVXF+lBS7/RTMdhyAD97jv+/fIS9seEOVSrjhQ30Ixm
	 vhEOX4BFiUkg7KaDUt4oL6jbtDE+uqbOUhBB3QyIwPx8C7Z9vNUQv3yMKGsW7wSTAXmmw
	 G461BSgxFi6ZsHK5xxrIJ74UDCZCBytUU5p+hb46mHH9nJN4a7VyLd31hXlcdVvPNZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xtyIL4MsZePu5U7HFMbJ3vzAnWw+a+jwuipcG/35FDk=;
	b=Wm5GoYWlGtdl7v4gWCSUsC5UjywkGFm59wJtvEXfaMlOV+NBGmHOwnJg/n65IN4O3ezh
	 kPtqZTSZTeKXTEpk6mJOyygR253u19rcSnk3rzmh72dCsgDzvGJs4wN2llIPWGBTx5uq8
	 aEE7gI0FvM+e+E2CkfhNIGvTjOjFH/4wF5KPI53bDN2r5IB5MuciUS5/YNh3QU7DwhdyB
	 ouRU8wEvHmZUfxxQgnr45mgO0GtqCGRgMtaXF22DEMOSTOUr5XTwYAAzmDg1Tym62nKtz
	 92Kr39I+Tude8vDzNFgj4796wnp7J2bW2Tuva+vDkaV86Bzu32Qdr0HkwZrhz9ZLiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ft6cJw9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59451606A31D;
	Mon,  7 Dec 2026 11:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ft6cJw9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97C021F0093B;
	Mon,  7 Dec 2026 11:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644339;
	bh=xtyIL4MsZePu5U7HFMbJ3vzAnWw+a+jwuipcG/35FDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ft6cJw9gQ0NVLVuctVQBJUSTilimIBVhn1rtEC25cBfOXDrqll/2/YRxNDdheo5M6
	 21Fp4Q60LSfHrd71ViHKWiK91dhRaG9MDijzyItHeGsV7S8L7400qAiSvuoDwJZiN6
	 V8KTuDDQqG7PbD41K9hzBYJ0A5qAERegpCKvmORv2YOxMe/cobakO8z8xyBMBVFt0m
	 I9Wo+HMkmEgfUraB+Fw4JZaeCAfNt0IoUpJ7ZOKEbFPhh+UVZaoeT2gqcuRi572sOK
	 L0Fh5InbvErjKJOHSvGCYfwO12SAg/4IzvMVtVxqPdgcV1b5njEf7MBppIsZWWNPNw
	 kpiPP51tUSl/w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/10] RDMA/bnxt_re: Allocate SRQ SWQ before creating HW SRQ
Date: Mon,  7 Dec 2026 11:51:01 +0000
Message-ID: <20261207115153.2995616-4-lee@kernel.org>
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

bnxt_qplib_create_srq() allocates srq->swq after sending the CREATE_SRQ
firmware command.  If kzalloc_objs() fails for a kernel SRQ, the error
path frees srq->hwq without destroying the newly created firmware SRQ,
leaking the hardware resource while leaving firmware referencing freed
DMA queue pages.

Allocate and initialise srq->swq right after bnxt_qplib_alloc_init_hwq()
and before issuing the CREATE_SRQ command.

Fixes: 5effcacc8a8f ("RDMA/bnxt_re: Avoid initializing the software queue for user queues")
Closes: https://sashiko.dev/#/bug/linux-3c65743b-c67b-418a-9b25-833601db751b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/infiniband/hw/bnxt_re/qplib_fp.c | 31 ++++++++++++------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/infiniband/hw/bnxt_re/qplib_fp.c b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
index 0ab3fedd03f0..c5045345138b 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_fp.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
@@ -649,7 +649,7 @@ int bnxt_qplib_create_srq(struct bnxt_qplib_res *res,
 	struct cmdq_create_srq req = {};
 	struct bnxt_qplib_pbl *pbl;
 	u16 pg_sz_lvl;
-	int rc, idx;
+	int rc;
 
 	hwq_attr.res = res;
 	hwq_attr.sginfo = &srq->sg_info;
@@ -659,6 +659,21 @@ int bnxt_qplib_create_srq(struct bnxt_qplib_res *res,
 	rc = bnxt_qplib_alloc_init_hwq(&srq->hwq, &hwq_attr);
 	if (rc)
 		return rc;
+
+	spin_lock_init(&srq->lock);
+	srq->start_idx = 0;
+	srq->last_idx = srq->hwq.max_elements - 1;
+	if (!srq->hwq.is_user) {
+		srq->swq = kzalloc_objs(*srq->swq, srq->hwq.max_elements);
+		if (!srq->swq) {
+			rc = -ENOMEM;
+			goto fail;
+		}
+		for (int idx = 0; idx < srq->hwq.max_elements; idx++)
+			srq->swq[idx].next_idx = idx + 1;
+		srq->swq[srq->last_idx].next_idx = -1;
+	}
+
 	srq->dbinfo.flags = 0;
 	bnxt_qplib_rcfw_cmd_prep((struct cmdq_base *)&req,
 				 CMDQ_BASE_OPCODE_CREATE_SRQ,
@@ -684,20 +699,6 @@ int bnxt_qplib_create_srq(struct bnxt_qplib_res *res,
 	if (rc)
 		goto fail;
 
-	spin_lock_init(&srq->lock);
-	srq->start_idx = 0;
-	srq->last_idx = srq->hwq.max_elements - 1;
-	if (!srq->hwq.is_user) {
-		srq->swq = kzalloc_objs(*srq->swq, srq->hwq.max_elements);
-		if (!srq->swq) {
-			rc = -ENOMEM;
-			goto fail;
-		}
-		for (idx = 0; idx < srq->hwq.max_elements; idx++)
-			srq->swq[idx].next_idx = idx + 1;
-		srq->swq[srq->last_idx].next_idx = -1;
-	}
-
 	srq->id = le32_to_cpu(resp.xid);
 	srq->dbinfo.hwq = &srq->hwq;
 	srq->dbinfo.xid = srq->id;
-- 
2.56.1.915.g69d5ec7298-goog

