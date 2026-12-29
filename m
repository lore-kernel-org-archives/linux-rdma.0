Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569035;
	b=V7kTFMHjSTVirmS1iszyzmXO85hdbzkTfKHO3DDTAMzxRxRdq+xB8PQnHT5P8oOpaMFW
	 7nbieOWsF/pAf5Thtgkx19TTsj9VmiL1S6SeiOmInhZRVs3Ff47Yp1RY27+4Rj0N6xpTd
	 V0k8ZDlDTRphHlNkw6lj4HmmBKpkRkyBL8iZi1pbP8U6QL6S+w35JBvmYttO94nJ4ycDQ
	 AUrfHaoIEff+lJ3tA4tVjPNmKZZmhE2Na/ZD+jps+ga77HFChA4upcXUQlfBptAHcSJ4q
	 3jfSwzT+jc7HtJnSb9A4rBpQRHOeEzr10DI9aVh4SX+7RPZhmIucly6PHr4uJ5kcMXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AvlgS51dJNpMxRKm4ndUTnbzOZF3qBhJPSgZAq2ONQ8=;
	b=iS/1d6d3Z0uSRFgQ+No5qXyOQSEg86jD0I1YBOoovH3VyjydGxx1vhL6X5TWTx3pl3tk
	 39zyabucxPtkS9UF4fcHVoqLevUt8INeYqj1VNGCgV/WTmGlpnFtyd3dj9LOAaPEmwrdn
	 KGJ2B1tZzmhIk+Ton0TOriwxt8bTY49WK96/5DmfoRBI4YYv+mWp3veYCOBWcqbfm+C3H
	 Zn3w+1GR6nPNinRmHFaHTRPW+HlmHFYcfELT6g6Pn0FPXse8HIPF55mNMo9a+DquGI0lB
	 WVW8hm77QBRXnk658ZAivCn/PDvcoBFs6EMHHr8dhkFBHQbRgtLdH7d3lyvxOozdqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X6tMjfhW;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030F5606A683
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 18:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 030F5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X6tMjfhW
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc73849f6fso2269389a91.3
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 10:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798569034; x=1799173834; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvlgS51dJNpMxRKm4ndUTnbzOZF3qBhJPSgZAq2ONQ8=;
        b=X6tMjfhW/z0MYINwZgvQYxIVAwNIUGr28umaUKjFKYUEpg/Dv7prE8TcUYzUfVJJ8O
         y43wV9EfDL0b4PEhSrl9oLj2s7SubqC3RYMJn+kAVjWu2HNs2JsbNZs+iVXhZM+zcc4i
         ynmuivLyMiOa6mlwMRogYib9KXG+TOJJ5eEg7o8HJwg6wgX7WLjxxZXQhPBcaRvVq3Y6
         Gvnr0tbg8s1ojb85NkdxvSoIoDjNVJdPgx3cNgsV9ludhYFi4SU1MHQfKp+FioBEqVcL
         C+LCn+QrJfxwh5kPrQQGCb7l65Q/8XpiobqQsSDhjquHU42TirhWltxA7+F3D8t7tonv
         AneQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569034; x=1799173834;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AvlgS51dJNpMxRKm4ndUTnbzOZF3qBhJPSgZAq2ONQ8=;
        b=WzYRjiIA3XZIhX7Q/ZoztzZQV1DM76DThoc4WlzG/7jpcZmkNr47mzuY4vyA/m2RNv
         GhIX2dO4QNqqID/fcUU55sHvnsE0+w0Bwolmiu4Fy6a3DkISyH+GwWS9JBVAkL/8Fa1/
         An0nzzc752HnTn9a53WJWYAOp1BCf7+01IZ4znQ3DhIyQzhd/hdKProKvTmJ2jQoMbkU
         JGCq7mCPCDokWW8i0d6jnWMfYb2AFjLLfR4wnBmesydbzM3tK3GOJjSPD8v5Jxcmk8k3
         FKZnCqHI3rxEt2KOZDQxNG6yHwtcuiK75VrSYn4j9nwBT9wboss5sg115jZ7hA8nbIw1
         IwSA==
X-Forwarded-Encrypted: i=1; AL+hErG6yMOZJlZw1DjxarKyzHBvCLNjCEvD/ya//mieWi3GRpPOAqhe7JzEEb64KSD0J7D54OTuALsq01eb@vger.kernel.org
X-Gm-Message-State: AB4q+uGHjDfCUpWCYlv18l3EdfqaTXlcSAHNOu1+oMDLynuht0vdXWTY
	oyuXuUytcDTxQfZfrMkfP9rIG+Cv6pF94OD5hc/VwAjuSOzCSZTxrgKPwmU6py4IzkVIZyveBZO
	+SPRUgp5pXi0VkguUPrg+N+6WjCRnru3gLQ==
X-Received: from pjrk1.prod.google.com ([2002:a17:90a:b681:b0:3b8:dd9c:f522])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1a82:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3bbbb4c6810mr19051059a91.24.1798569033938;
 Tue, 29 Dec 2026 10:30:33 -0800 (PST)
Date: Tue, 29 Dec 2026 18:30:33 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229183032.1900725-2-rathodpriyank@google.com>
Subject: [PATCH rdma-next] RDMA/irdma: Synchronize shared DPC tasklet with AEQ
 setup and teardown
From: Priyank Rathod <rathodpriyank@google.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>
Cc: Jacob Moroni <jmoroni@google.com>, Mustafa Ismail <mustafa.ismail@intel.com>, 
	Shiraz Saleem <shiraz.saleem@intel.com>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When AEQ and CEQ0 share MSI-X vector 0 (rf->msix_shared), irdma_dpc()
runs while CEQ0 is active and calls irdma_process_aeq() unconditionally:

- During teardown, irdma_ctrl_deinit_hw() destroys the AEQ before
  irdma_del_ceq_0() frees the shared IRQ and kills rf->dpc_tasklet.
  irdma_destroy_aeq() skips clearing aeq->sc_aeq.size when rf->reset is
  set, and even on normal teardown does not wait for an in-flight
  irdma_dpc() before freeing AEQ memory, causing a use-after-free in
  irdma_sc_get_next_aeqe().
- During probe, irdma_sc_aeq_init() sets aeq->sc_aeq.size before
  initializing aeqe_base and the ring fields or completing
  IRDMA_OP_AEQ_CREATE, exposing an uninitialized AEQ to a concurrent
  irdma_dpc() and leaving size non-zero if AEQ creation fails.

Replace the overloaded sc_aeq.size check with a dedicated aeq->enabled
flag and remove the now-unused sc_aeq.size field:

- Publish aeq->enabled with smp_store_release() in irdma_setup_aeq()
  only after irdma_create_aeq() succeeds, and guard irdma_process_aeq()
  with smp_load_acquire().
- Clear aeq->enabled in irdma_destroy_aeq() unconditionally before
  checking rf->reset or freeing AEQ memory. In the shared-vector path,
  wrap the clear in tasklet_disable()/tasklet_enable() so any in-flight
  irdma_dpc() finishes and subsequent invocations observe false while
  CEQ0 completions continue running.

Fixes: 44d9e52977a1 ("RDMA/irdma: Implement device initialization definitions")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/infiniband/hw/irdma/ctrl.c |  1 -
 drivers/infiniband/hw/irdma/hw.c   | 13 +++++++++++--
 drivers/infiniband/hw/irdma/main.h |  1 +
 drivers/infiniband/hw/irdma/type.h |  1 -
 4 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/ctrl.c b/drivers/infiniband/hw/irdma/ctrl.c
index f6a8af326185..fdba29536e4f 100644
--- a/drivers/infiniband/hw/irdma/ctrl.c
+++ b/drivers/infiniband/hw/irdma/ctrl.c
@@ -4575,7 +4575,6 @@ int irdma_sc_aeq_init(struct irdma_sc_aeq *aeq,
 	if (info->virtual_map && info->first_pm_pbl_idx >= pble_obj_cnt)
 		return -EINVAL;
 
-	aeq->size = sizeof(*aeq);
 	aeq->polarity = 1;
 	aeq->aeqe_base = (struct irdma_sc_aeqe *)info->aeqe_base;
 	aeq->dev = info->dev;
diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/irdma/hw.c
index a03daa63905d..bb435df7a64a 100644
--- a/drivers/infiniband/hw/irdma/hw.c
+++ b/drivers/infiniband/hw/irdma/hw.c
@@ -299,7 +299,8 @@ static void irdma_process_aeq(struct irdma_pci_f *rf)
 
 	u32 aeqcnt = 0;
 
-	if (!sc_aeq->size)
+	/* Pairs with smp_store_release() in irdma_setup_aeq() */
+	if (!smp_load_acquire(&aeq->enabled))
 		return;
 
 	do {
@@ -755,11 +756,16 @@ static void irdma_destroy_aeq(struct irdma_pci_f *rf)
 			rf->sc_dev.irq_ops->irdma_cfg_aeq(&rf->sc_dev,
 							  rf->iw_msixtbl->idx, false);
 		irdma_destroy_irq(rf, rf->iw_msixtbl, rf);
+		WRITE_ONCE(aeq->enabled, false);
+	} else {
+		/* Quiesce shared CEQ0/AEQ tasklet before freeing AEQ memory */
+		tasklet_disable(&rf->dpc_tasklet);
+		WRITE_ONCE(aeq->enabled, false);
+		tasklet_enable(&rf->dpc_tasklet);
 	}
 	if (rf->reset)
 		goto exit;
 
-	aeq->sc_aeq.size = 0;
 	status = irdma_cqp_aeq_cmd(dev, &aeq->sc_aeq, IRDMA_OP_AEQ_DESTROY);
 	if (status)
 		ibdev_dbg(to_ibdev(dev), "ERR: Destroy AEQ failed %d\n", status);
@@ -1613,6 +1619,9 @@ static int irdma_setup_aeq(struct irdma_pci_f *rf)
 	if (status)
 		return status;
 
+	/* Pairs with smp_load_acquire() in irdma_process_aeq() */
+	smp_store_release(&rf->aeq.enabled, true);
+
 	status = irdma_cfg_aeq_vector(rf);
 	if (status) {
 		irdma_destroy_aeq(rf);
diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 813d0eb33ec8..69038d6ccda9 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -208,6 +208,7 @@ struct irdma_aeq {
 	struct irdma_dma_mem mem;
 	struct irdma_pble_alloc palloc;
 	bool virtual_map;
+	bool enabled;
 };
 
 struct irdma_arp_entry {
diff --git a/drivers/infiniband/hw/irdma/type.h b/drivers/infiniband/hw/irdma/type.h
index 8b4d2c0b283f..05eeae683237 100644
--- a/drivers/infiniband/hw/irdma/type.h
+++ b/drivers/infiniband/hw/irdma/type.h
@@ -474,7 +474,6 @@ struct irdma_sc_cqp {
 };
 
 struct irdma_sc_aeq {
-	u32 size;
 	u64 aeq_elem_pa;
 	struct irdma_sc_dev *dev;
 	struct irdma_sc_aeqe *aeqe_base;

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.98.0.rc2.307.g244b56dba8-goog

