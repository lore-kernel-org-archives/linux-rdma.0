Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548075;
	b=iwin0QkXIIVUG/qshTtHx9/cdJWRuQT0tAAH2dYXRkDQBTKGn010pRm5mIWa0b3h3pgv
	 bk6ZhreMQWGoBHZpb4vlwIpO5s2jxZmjArBM4vlP0ZfhkNvWufmhR8smce99pDUT64d7Z
	 QyVYIgRIlWRY2aO3luvgLvz2UlzuK3zbdadv4vNQrX4HB36dhiaQDEOwSJZSk4dmC3Fz0
	 IGofX+iTefXIQgoenQFIt4hRr95MAQjCGEapLLEv/ng4MsNN8T73oVSZYg+JUtA8wyVSQ
	 MuI+vwGzKDQf2YrlOIba/Cnv5Ir574Asm7q9spD8jJda4kXVTlKD+WTvRSzW5q6bXMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=R9PuPOrO23q/0+VrzFtb8Kf/UAfUqwNWBx1okg5lrWA=;
	b=P7meZDF/r940bH2OkDkexL73PjKLPMIdyoiPT1xg+r6thVb1lKaoZsuA49ZC6A/gozOr
	 +eF5beiQVOlfFxZNUwmmRHJHolBYy/K2odz6ss1loUY/7U+LXHVr3PVv8lxy8sx5G1eim
	 zhjDtKqgskUrb36Nxfj9v0+YohuskaEqrz/rg9ZG3+ekq5ngUI2y2/pHxf5IKzmL2hN0s
	 PD/GTWEgV49E1cv/Cb7BSWZsfnZowrRyMWptIPhCNS2QA6QbAq/FiXy0TShghk2MMuFog
	 mpz32+F0TpNel1pq1NqWbz2NgyW5kvc1/cmL4rUg+Q4lqj6SR6fnvRGhWqpbIlQAo8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="gi0RQuG/";
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62272606A331
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 22:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62272606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gi0RQuG/
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so11595915ad.3
        for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 14:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548074; x=1798152874; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R9PuPOrO23q/0+VrzFtb8Kf/UAfUqwNWBx1okg5lrWA=;
        b=gi0RQuG/tPpNYcBM4S8FtrGgGIykLrbuVsh/V38Maj1rvkWFVcm/JZw9aEy1nt6uU9
         0hHe53ZxIU1ILJrxQAXMkiEYJtAbZQNlfgG2e6rwEvPFD9/URutEj9kjfWJmkk34bTrj
         viKBne7xZW1e5G3dXxI+0/jzcCKFPS7IdxgzGDcjdPww6LKxhy2dJfVKI/LK/mcdUQF8
         QSArhBXSHf30CN4jheUq/DVupQ6Ao+80Jtdl/43gh7Hi5TkpHcvVj18qVujRS5twnYEe
         npT8IYDXZYOEewYRWiVLeI4Vj3XOtkmI6mdV1MwU9n20Oz4a68W96upYiURF17NQy8qr
         Blhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548074; x=1798152874;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9PuPOrO23q/0+VrzFtb8Kf/UAfUqwNWBx1okg5lrWA=;
        b=SbkxUrI7doV8n3NSTFr4fYwXvVdBEIc5WOiq0rswyeMBXoR7L1j1CsxSOwE7nt/CZE
         ZZh2zK8geaVidkHHzkzXQMg4/H15ofPCqfPh8NkFOiiBE4IMOu0+k0Ghb+HmpBfL1zW5
         8p0ih69qoDUSdKIS06Wl9kEDhFpdul8oRY94SqIKzUVOnWLl52B9waQfkQJKYn82yyFz
         iIOauIRxHprNFxymBGlzr65hPcaiMVsQoHUobxaf4kF6S4UpZP+2Ke4kkHId7RBreOr5
         m5q8ep7VKq6mq0Sb+Wx96sK/ntWtKMy9fxnJzj/++Dz5IiO/6+9hgabvlAq/YXRQP4Aq
         aPDw==
X-Gm-Message-State: AB4q+uFyt8wneebFmTw7/nC2BTaXqSS/uepxNs9ieyt0bHbyBB07V++3
	tlTbeBFHnLvys3XIYaa+vG6lATuU+mSnqM2SS/umDrzoIEpUqGZTzqNJjTwFqnYwn8hok+fPs7S
	qdsdzcpWJRd1lmh+CaWCcFNU1KYYZN/D31g==
X-Received: from plhs16.prod.google.com ([2002:a17:903:3210:b0:2f5:3dc9:ca70])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:41c5:b0:2f0:60c4:9cf5 with SMTP id d9443c01a7336-2f548ff21famr29624725ad.61.1797548073250;
 Thu, 17 Dec 2026 14:54:33 -0800 (PST)
Date: Thu, 17 Dec 2026 22:54:28 +0000
In-Reply-To: <20261217225428.2470806-1-rathodpriyank@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217225428.2470806-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217225428.2470806-3-rathodpriyank@google.com>
Subject: [PATCH 2/2] RDMA/irdma: Skip hardware teardown when the PCI function
 is unreachable
From: Priyank Rathod <rathodpriyank@google.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When DPC contains the link, ice calls ice_unplug_aux_dev() from its
.error_detected() callback, before the link is reset, so icrdma_remove()
runs while the function cannot be reached. A surprise removal reaches the
remove paths the same way, and if DPC containment occurs while driver
remove or unbind already holds device_lock(), error_state can still be
pci_channel_io_normal throughout teardown. irdma then still accesses BAR0
during teardown: ice_rdma_update_vsi_filter() and ice_del_rdma_qset() send
adminq commands, irdma_destroy_cqp() polls CCQPSTATUS, CEQ 0 and CCQ
destroy poll for completion, the IRQ, AEQ/CEQ and HMC teardown write
registers, and the GEN1 stats timer reads BAR0 counters. These reads
complete with Unsupported Request, which firmware-first platforms
escalate to a machine check, and some arm64 root complexes raise SError
on these accesses.

A frozen channel alone is not enough to skip the teardown: with AER-only
recovery the link is still up when .error_detected() runs, ice has not
disabled the function, and the device can keep writing to the CQP, CCQ
and event queues. Those queues must still be destroyed before their
memory is freed.

- Add irdma_latch_pci_unreachable() to probe the function once at coarse
  teardown, error, and timeout boundaries (GEN1/GEN2/GEN3 remove paths,
  irdma_rt_deinit_hw() entry and before stats teardown,
  irdma_ctrl_deinit_hw() entry and once before the CEQ/HMC teardown
  loops and CEQ 0/CCQ/CQP destroy, setup error-unwind paths,
  irdma_reinitialize_ieq(), icrdma_prep_tc_change(),
  icrdma_iidc_event_handler(), irdma_process_aeq() overflow,
  irdma_umem_dmabuf_revoke() errors, GEN1 periodic stats timer
  irdma_hw_stats_timeout(), failed HMC/CEQ/qset/virtchnl teardowns, and
  CQP final timeouts). It calls pci_device_is_present() directly so
  normal-state dead devices are detected while AER-only recovery still
  proceeds normally. Once absent, it publishes rf->reset = true and
  sc_dev.vchnl_up = false before smp_store_release(&rf->pci_unreachable,
  true). Also add irdma_latch_pci_unreachable_ratelimited() using
  ktime_get_mono_fast_ns() and per-device atomic64_t next_pci_probe_ns
  so concurrent CQP waiters on a stalled device issue at most one config
  read per 100 ms across rf.
- Add a fast cached irdma_pci_unreachable() helper using
  smp_load_acquire(&rf->pci_unreachable) for hot, atomic, unprivileged,
  and per-queue/per-object loop paths (irdma_destroy_irq(),
  irdma_destroy_aeq(), irdma_destroy_ceq(), per-CEQ and per-HMC-type
  teardown loops, irdma_cqp_gather_stats_gen1(),
  icrdma_lan_unregister_qset(), ig3rdma_vchnl_send_sync(),
  irdma_invalidate_pf_hmc_pd(), irdma_dpc(), irdma_ceq_dpc(),
  irdma_cqp_ce_handler(), irdma_process_cqp_cmd(), irdma_process_bh(),
  and irdma_handle_cqp_op()) so readers observe consistent reset/vchnl_up
  state without issuing repeated or user-triggerable PCI config reads
  under global pci_lock. Track the local reset decision in
  icrdma_iidc_event_handler() with a local bool so concurrent reset
  writes do not trigger request_reset() on an HMC-only event.
- Abort CQP wait loops promptly only when the PCI function becomes
  unreachable (not on online rf->reset, where hardware and
  irdma_process_bh() remain active and returning early would risk
  use-after-free on queued cqp_cmd_head entries or DMA-after-free on
  in-flight WQEs). Check irdma_pci_unreachable() under dev->cqp_lock in
  irdma_process_cqp_cmd() and irdma_process_bh(), and synchronize via
  irdma_sync_cqp_bh() before returning -ENODEV from irdma_wait_event()
  and irdma_create_hw_ah_atomic(). In irdma_wait_event(), gate
  irdma_latch_pci_unreachable_ratelimited() on stalled CQP progress
  (cqp_timeout.count > 0 after irdma_check_cqp_progress()) and check
  irdma_latch_pci_unreachable() before requesting reset on final timeout.
  For non-sleeping AH creation, replace irdma_gsi_ud_qp_ah_cb() (which
  wrote into ah from the completion callback) with
  irdma_create_hw_ah_atomic() completing on the refcounted
  cqp_request->comp, polling completion_done() or cached unreachability
  with a timekeeping-free fast path that only checks
  irdma_check_cqp_progress() and calls
  irdma_latch_pci_unreachable_ratelimited() every 4096 iterations when
  CQP progress stalls (plus a final check on timeout), and updating
  ah_valid only after completion on the caller thread so early aborts or
  timeouts cannot use-after-free ah.
- Guard irdma_reinitialize_ieq() against unreachable or resetting devices
  so an iWARP MTU change does not tear down vsi->ieq or call
  request_reset() on a dead function, and handle NULL rsrc safely in
  irdma_puda_dele_rsrc() in case IEQ recreation fails mid-way.
- Pair concurrent accesses to rf->reset and sc_dev.vchnl_up with
  READ_ONCE()/WRITE_ONCE() across the driver to avoid data races with
  lockless latching.
- When unreachable, skip irdma_sc_cqp_destroy() (still freeing sdbuf),
  the IRQ disable and AEQ/CEQ cfg writes, CEQ 0, AEQ and CCQ destroy,
  HMC SD CQP updates and PDINV writes, ice VSI filter and qset adminq
  calls, GEN1 BAR0 stats reads, and make the DPC tasklets and CQP
  completion handler return early so they do not re-arm interrupts or
  ring doorbells.
- Keep CQP destroy gated on unreachability only, not on rf->reset, since
  an online function reset still needs the CQP destroyed before the
  reset.

Fixes: 44d9e52977a1 ("RDMA/irdma: Implement device initialization definitions")
Fixes: d5edd33364a5 ("RDMA/irdma: Add GEN3 core driver support")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/infiniband/hw/irdma/cm.c         |   5 +-
 drivers/infiniband/hw/irdma/ctrl.c       |   8 +-
 drivers/infiniband/hw/irdma/hmc.c        |   5 +
 drivers/infiniband/hw/irdma/hw.c         | 102 ++++++++++++++-----
 drivers/infiniband/hw/irdma/i40iw_if.c   |   3 +-
 drivers/infiniband/hw/irdma/icrdma_if.c  |  24 ++++-
 drivers/infiniband/hw/irdma/ig3rdma_if.c |  15 ++-
 drivers/infiniband/hw/irdma/main.c       |   2 +
 drivers/infiniband/hw/irdma/main.h       |  89 +++++++++++++++-
 drivers/infiniband/hw/irdma/puda.c       |   3 +
 drivers/infiniband/hw/irdma/utils.c      |  55 ++++++----
 drivers/infiniband/hw/irdma/verbs.c      | 123 +++++++++++++++++++----
 drivers/infiniband/hw/irdma/virtchnl.c   |  20 ++--
 13 files changed, 361 insertions(+), 93 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/cm.c b/drivers/infiniband/hw/irdma/cm.c
index 91c0e7298283..0cdbb23841c5 100644
--- a/drivers/infiniband/hw/irdma/cm.c
+++ b/drivers/infiniband/hw/irdma/cm.c
@@ -3545,7 +3545,8 @@ static void irdma_cm_disconn_true(struct irdma_qp *iwqp)
 	    original_hw_tcp_state == IRDMA_TCP_STATE_TIME_WAIT ||
 	    last_ae == IRDMA_AE_RDMAP_ROE_BAD_LLP_CLOSE ||
 	    last_ae == IRDMA_AE_BAD_CLOSE ||
-	    last_ae == IRDMA_AE_LLP_CONNECTION_RESET || iwdev->rf->reset || !cm_id) {
+	    last_ae == IRDMA_AE_LLP_CONNECTION_RESET ||
+	    READ_ONCE(iwdev->rf->reset) || !cm_id) {
 		issue_close = 1;
 		iwqp->cm_id = NULL;
 		qp->term_flags = 0;
@@ -4312,7 +4313,7 @@ void irdma_cm_teardown_connections(struct irdma_device *iwdev, u32 *ipaddr,
 				       teardown_entry);
 		attr.qp_state = IB_QPS_ERR;
 		irdma_modify_qp(&cm_node->iwqp->ibqp, &attr, IB_QP_STATE, NULL);
-		if (iwdev->rf->reset)
+		if (READ_ONCE(iwdev->rf->reset))
 			irdma_cm_disconn(cm_node->iwqp);
 		irdma_rem_ref_cm_node(cm_node);
 	}
diff --git a/drivers/infiniband/hw/irdma/ctrl.c b/drivers/infiniband/hw/irdma/ctrl.c
index ef8627f070ce..5b790c553ad8 100644
--- a/drivers/infiniband/hw/irdma/ctrl.c
+++ b/drivers/infiniband/hw/irdma/ctrl.c
@@ -3,6 +3,7 @@
 #include <linux/etherdevice.h>
 
 #include "osdep.h"
+#include "main.h"
 #include "hmc.h"
 #include "defs.h"
 #include "type.h"
@@ -6355,7 +6356,9 @@ int irdma_process_cqp_cmd(struct irdma_sc_dev *dev,
 	unsigned long flags;
 
 	spin_lock_irqsave(&dev->cqp_lock, flags);
-	if (list_empty(&dev->cqp_cmd_head) && !irdma_cqp_ring_full(dev->cqp))
+	if (irdma_pci_unreachable(dev_to_rf(dev)))
+		status = -ENODEV;
+	else if (list_empty(&dev->cqp_cmd_head) && !irdma_cqp_ring_full(dev->cqp))
 		status = irdma_exec_cqp_cmd(dev, pcmdinfo);
 	else
 		list_add_tail(&pcmdinfo->cqp_cmd_entry, &dev->cqp_cmd_head);
@@ -6374,7 +6377,8 @@ int irdma_process_bh(struct irdma_sc_dev *dev)
 	unsigned long flags;
 
 	spin_lock_irqsave(&dev->cqp_lock, flags);
-	while (!list_empty(&dev->cqp_cmd_head) &&
+	while (!irdma_pci_unreachable(dev_to_rf(dev)) &&
+	       !list_empty(&dev->cqp_cmd_head) &&
 	       !irdma_cqp_ring_full(dev->cqp)) {
 		pcmdinfo = (struct cqp_cmds_info *)irdma_remove_cqp_head(dev);
 		status = irdma_exec_cqp_cmd(dev, pcmdinfo);
diff --git a/drivers/infiniband/hw/irdma/hmc.c b/drivers/infiniband/hw/irdma/hmc.c
index da18add141da..488a2229ad58 100644
--- a/drivers/infiniband/hw/irdma/hmc.c
+++ b/drivers/infiniband/hw/irdma/hmc.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
 /* Copyright (c) 2015 - 2021 Intel Corporation */
 #include "osdep.h"
+#include "main.h"
 #include "hmc.h"
 #include "defs.h"
 #include "type.h"
@@ -105,10 +106,14 @@ static void irdma_clr_sd_entry(u32 idx, enum irdma_sd_entry_type type,
 static inline void irdma_invalidate_pf_hmc_pd(struct irdma_sc_dev *dev, u32 sd_idx,
 					      u32 pd_idx)
 {
+	struct irdma_pci_f *rf = dev_to_rf(dev);
 	u32 val = FIELD_PREP(IRDMA_PFHMC_PDINV_PMSDIDX, sd_idx) |
 		  FIELD_PREP(IRDMA_PFHMC_PDINV_PMSDPARTSEL, 1) |
 		  FIELD_PREP(IRDMA_PFHMC_PDINV_PMPDIDX, pd_idx);
 
+	if (irdma_pci_unreachable(rf))
+		return;
+
 	writel(val, dev->hw_regs[IRDMA_PFHMC_PDINV]);
 }
 
diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/irdma/hw.c
index 1d57b3c9f490..982489dd7608 100644
--- a/drivers/infiniband/hw/irdma/hw.c
+++ b/drivers/infiniband/hw/irdma/hw.c
@@ -301,8 +301,10 @@ static void irdma_process_aeq(struct irdma_pci_f *rf)
 
 		if (info->aeqe_overflow) {
 			ibdev_err(&iwdev->ibdev, "AEQ has overflowed\n");
-			rf->reset = true;
-			rf->gen_ops.request_reset(rf);
+			if (!irdma_latch_pci_unreachable(rf)) {
+				WRITE_ONCE(rf->reset, true);
+				rf->gen_ops.request_reset(rf);
+			}
 			return;
 		}
 
@@ -537,10 +539,14 @@ static void irdma_dpc(struct tasklet_struct *t)
 {
 	struct irdma_pci_f *rf = from_tasklet(rf, t, dpc_tasklet);
 
+	if (irdma_pci_unreachable(rf))
+		return;
+
 	if (rf->msix_shared)
 		irdma_process_ceq(rf, rf->ceqlist);
 	irdma_process_aeq(rf);
-	irdma_ena_intr(&rf->sc_dev, rf->iw_msixtbl[0].idx);
+	if (!irdma_pci_unreachable(rf))
+		irdma_ena_intr(&rf->sc_dev, rf->iw_msixtbl[0].idx);
 }
 
 /**
@@ -552,8 +558,12 @@ static void irdma_ceq_dpc(struct tasklet_struct *t)
 	struct irdma_ceq *iwceq = from_tasklet(iwceq, t, dpc_tasklet);
 	struct irdma_pci_f *rf = iwceq->rf;
 
+	if (irdma_pci_unreachable(rf))
+		return;
+
 	irdma_process_ceq(rf, iwceq);
-	irdma_ena_intr(&rf->sc_dev, iwceq->msix_idx);
+	if (!irdma_pci_unreachable(rf))
+		irdma_ena_intr(&rf->sc_dev, iwceq->msix_idx);
 }
 
 /**
@@ -656,7 +666,8 @@ static void irdma_destroy_irq(struct irdma_pci_f *rf,
 {
 	struct irdma_sc_dev *dev = &rf->sc_dev;
 
-	dev->irq_ops->irdma_dis_irq(dev, msix_vec->idx);
+	if (!irdma_pci_unreachable(rf))
+		dev->irq_ops->irdma_dis_irq(dev, msix_vec->idx);
 	irq_update_affinity_hint(msix_vec->irq, NULL);
 	free_irq(msix_vec->irq, dev_id);
 	if (rf == dev_id) {
@@ -681,9 +692,16 @@ static void irdma_destroy_cqp(struct irdma_pci_f *rf)
 	struct irdma_cqp *cqp = &rf->cqp;
 	int status = 0;
 
-	status = irdma_sc_cqp_destroy(dev->cqp);
-	if (status)
-		ibdev_dbg(to_ibdev(dev), "ERR: Destroy CQP failed %d\n", status);
+	if (!irdma_latch_pci_unreachable(rf)) {
+		status = irdma_sc_cqp_destroy(dev->cqp);
+		if (status)
+			ibdev_dbg(to_ibdev(dev), "ERR: Destroy CQP failed %d\n",
+				  status);
+	} else if (dev->cqp->sdbuf.va) {
+		dma_free_coherent(dev->hw->device, dev->cqp->sdbuf.size,
+				  dev->cqp->sdbuf.va, dev->cqp->sdbuf.pa);
+		dev->cqp->sdbuf.va = NULL;
+	}
 
 	irdma_cleanup_pending_cqp_op(rf);
 	dma_free_coherent(dev->hw->device, cqp->sq.size, cqp->sq.va,
@@ -723,12 +741,12 @@ static void irdma_destroy_aeq(struct irdma_pci_f *rf)
 	int status = -EBUSY;
 
 	if (!rf->msix_shared) {
-		if (rf->sc_dev.privileged)
+		if (rf->sc_dev.privileged && !irdma_pci_unreachable(rf))
 			rf->sc_dev.irq_ops->irdma_cfg_aeq(&rf->sc_dev,
 							  rf->iw_msixtbl->idx, false);
 		irdma_destroy_irq(rf, rf->iw_msixtbl, rf);
 	}
-	if (rf->reset)
+	if (irdma_pci_unreachable(rf) || READ_ONCE(rf->reset))
 		goto exit;
 
 	aeq->sc_aeq.size = 0;
@@ -759,19 +777,22 @@ static void irdma_destroy_ceq(struct irdma_pci_f *rf, struct irdma_ceq *iwceq)
 	struct irdma_sc_dev *dev = &rf->sc_dev;
 	int status;
 
-	if (rf->reset)
+	if (irdma_pci_unreachable(rf) || READ_ONCE(rf->reset))
 		goto exit;
 
 	status = irdma_sc_ceq_destroy(&iwceq->sc_ceq, 0, 1);
 	if (status) {
+		irdma_latch_pci_unreachable(rf);
 		ibdev_dbg(to_ibdev(dev), "ERR: CEQ destroy command failed %d\n", status);
 		goto exit;
 	}
 
 	status = irdma_sc_cceq_destroy_done(&iwceq->sc_ceq);
-	if (status)
+	if (status) {
+		irdma_latch_pci_unreachable(rf);
 		ibdev_dbg(to_ibdev(dev), "ERR: CEQ destroy completion failed %d\n",
 			  status);
+	}
 exit:
 	dma_free_coherent(dev->hw->device, iwceq->mem.size, iwceq->mem.va,
 			  iwceq->mem.pa);
@@ -789,9 +810,11 @@ static void irdma_del_ceq_0(struct irdma_pci_f *rf)
 	struct irdma_ceq *iwceq = rf->ceqlist;
 	struct irdma_msix_vector *msix_vec;
 
+	irdma_latch_pci_unreachable(rf);
+
 	if (rf->msix_shared) {
 		msix_vec = &rf->iw_msixtbl[0];
-		if (rf->sc_dev.privileged)
+		if (rf->sc_dev.privileged && !irdma_pci_unreachable(rf))
 			rf->sc_dev.irq_ops->irdma_cfg_ceq(&rf->sc_dev,
 							  msix_vec->ceq_id,
 							  msix_vec->idx, false);
@@ -824,14 +847,17 @@ static void irdma_del_ceqs(struct irdma_pci_f *rf)
 	else
 		msix_vec = &rf->iw_msixtbl[2];
 
+	irdma_latch_pci_unreachable(rf);
+
 	for (i = 1; i < rf->ceqs_count; i++, msix_vec++, iwceq++) {
-		if (rf->sc_dev.privileged)
+		if (rf->sc_dev.privileged && !irdma_pci_unreachable(rf))
 			rf->sc_dev.irq_ops->irdma_cfg_ceq(&rf->sc_dev,
 							  msix_vec->ceq_id,
 							  msix_vec->idx, false);
 		irdma_destroy_irq(rf, msix_vec, iwceq);
-		irdma_cqp_ceq_cmd(&rf->sc_dev, &iwceq->sc_ceq,
-				  IRDMA_OP_CEQ_DESTROY);
+		if (!irdma_pci_unreachable(rf))
+			irdma_cqp_ceq_cmd(&rf->sc_dev, &iwceq->sc_ceq,
+					  IRDMA_OP_CEQ_DESTROY);
 		dma_free_coherent(rf->sc_dev.hw->device, iwceq->mem.size,
 				  iwceq->mem.va, iwceq->mem.pa);
 		iwceq->mem.va = NULL;
@@ -855,7 +881,7 @@ static void irdma_destroy_ccq(struct irdma_pci_f *rf)
 	if (rf->cqp_cmpl_wq)
 		destroy_workqueue(rf->cqp_cmpl_wq);
 
-	if (!rf->reset)
+	if (!irdma_latch_pci_unreachable(rf) && !READ_ONCE(rf->reset))
 		status = irdma_sc_ccq_destroy(dev->ccq, 0, true);
 	if (status)
 		ibdev_dbg(to_ibdev(dev), "ERR: CCQ destroy failed %d\n", status);
@@ -883,9 +909,11 @@ static void irdma_close_hmc_objects_type(struct irdma_sc_dev *dev,
 	info.rsrc_type = obj_type;
 	info.count = hmc_info->hmc_obj[obj_type].cnt;
 	info.privileged = privileged;
-	if (irdma_sc_del_hmc_obj(dev, &info, reset))
+	if (irdma_sc_del_hmc_obj(dev, &info, reset)) {
+		irdma_latch_pci_unreachable(dev_to_rf(dev));
 		ibdev_dbg(to_ibdev(dev), "ERR: del HMC obj of type %d failed\n",
 			  obj_type);
+	}
 }
 
 /**
@@ -900,12 +928,17 @@ static void irdma_del_hmc_objects(struct irdma_sc_dev *dev,
 				  struct irdma_hmc_info *hmc_info, bool privileged,
 				  bool reset, enum irdma_vers vers)
 {
+	struct irdma_pci_f *rf = dev_to_rf(dev);
 	unsigned int i;
 
+	irdma_latch_pci_unreachable(rf);
+
 	for (i = 0; i < IW_HMC_OBJ_TYPE_NUM; i++) {
 		if (dev->hmc_info->hmc_obj[iw_hmc_obj_types[i]].cnt)
 			irdma_close_hmc_objects_type(dev, iw_hmc_obj_types[i],
-						     hmc_info, privileged, reset);
+						     hmc_info, privileged,
+						     irdma_pci_unreachable(rf) ||
+						     reset);
 		if (vers == IRDMA_GEN_1 && i == IRDMA_HMC_IW_TIMER)
 			break;
 	}
@@ -1262,6 +1295,7 @@ static int irdma_cfg_ceq_vector(struct irdma_pci_f *rf, struct irdma_ceq *iwceq,
 		if (!status)
 			return 0;
 
+		irdma_latch_pci_unreachable(rf);
 		if (rf->msix_shared && !ceq_id)
 			irdma_destroy_irq(rf, msix_vec, rf);
 		else
@@ -1396,6 +1430,7 @@ static int irdma_setup_ceq_0(struct irdma_pci_f *rf)
 	iwceq->msix_idx = msix_vec->idx;
 	status = irdma_cfg_ceq_vector(rf, iwceq, 0, msix_vec);
 	if (status) {
+		irdma_latch_pci_unreachable(rf);
 		irdma_destroy_ceq(rf, iwceq);
 		goto exit;
 	}
@@ -1448,6 +1483,7 @@ static int irdma_setup_ceqs(struct irdma_pci_f *rf, u16 vsi_idx)
 		iwceq->msix_idx = msix_vec->idx;
 		status = irdma_cfg_ceq_vector(rf, iwceq, ceq_id, msix_vec);
 		if (status) {
+			irdma_latch_pci_unreachable(rf);
 			irdma_destroy_ceq(rf, iwceq);
 			goto del_ceqs;
 		}
@@ -1587,6 +1623,7 @@ static int irdma_setup_aeq(struct irdma_pci_f *rf)
 
 	status = irdma_cfg_aeq_vector(rf);
 	if (status) {
+		irdma_latch_pci_unreachable(rf);
 		irdma_destroy_aeq(rf);
 		return status;
 	}
@@ -1664,10 +1701,16 @@ void irdma_reinitialize_ieq(struct irdma_sc_vsi *vsi)
 	struct irdma_device *iwdev = vsi->back_vsi;
 	struct irdma_pci_f *rf = iwdev->rf;
 
+	if (irdma_latch_pci_unreachable(rf) || READ_ONCE(rf->reset))
+		return;
+
 	irdma_puda_dele_rsrc(vsi, IRDMA_PUDA_RSRC_TYPE_IEQ, false);
 	if (irdma_initialize_ieq(iwdev)) {
-		iwdev->rf->reset = true;
-		rf->gen_ops.request_reset(rf);
+		if (!irdma_latch_pci_unreachable(rf) &&
+		    !READ_ONCE(rf->reset)) {
+			WRITE_ONCE(rf->reset, true);
+			rf->gen_ops.request_reset(rf);
+		}
 	}
 }
 
@@ -1808,6 +1851,8 @@ void irdma_rt_deinit_hw(struct irdma_device *iwdev)
 {
 	ibdev_dbg(&iwdev->ibdev, "INIT: state = %d\n", iwdev->init_state);
 
+	irdma_latch_pci_unreachable(iwdev->rf);
+
 	switch (iwdev->init_state) {
 	case IP_ADDR_REGISTERED:
 		if (iwdev->rf->sc_dev.hw_attrs.uk_attrs.hw_rev == IRDMA_GEN_1)
@@ -1817,13 +1862,15 @@ void irdma_rt_deinit_hw(struct irdma_device *iwdev)
 	case IEQ_CREATED:
 		if (!iwdev->roce_mode)
 			irdma_puda_dele_rsrc(&iwdev->vsi, IRDMA_PUDA_RSRC_TYPE_IEQ,
-					     iwdev->rf->reset);
+					     irdma_pci_unreachable(iwdev->rf) ||
+					     READ_ONCE(iwdev->rf->reset));
 		fallthrough;
 	case ILQ_CREATED:
 		if (!iwdev->roce_mode)
 			irdma_puda_dele_rsrc(&iwdev->vsi,
 					     IRDMA_PUDA_RSRC_TYPE_ILQ,
-					     iwdev->rf->reset);
+					     irdma_pci_unreachable(iwdev->rf) ||
+					     READ_ONCE(iwdev->rf->reset));
 		break;
 	default:
 		ibdev_warn(&iwdev->ibdev, "bad init_state = %d\n", iwdev->init_state);
@@ -1832,6 +1879,7 @@ void irdma_rt_deinit_hw(struct irdma_device *iwdev)
 
 	irdma_cleanup_cm_core(&iwdev->cm_core);
 	if (iwdev->vsi.pestat) {
+		irdma_latch_pci_unreachable(iwdev->rf);
 		irdma_vsi_stats_free(&iwdev->vsi);
 		kfree(iwdev->vsi.pestat);
 	}
@@ -1898,6 +1946,7 @@ void irdma_ctrl_deinit_hw(struct irdma_pci_f *rf)
 	enum init_completion_state state = rf->init_state;
 
 	rf->init_state = INVALID_STATE;
+	irdma_latch_pci_unreachable(rf);
 
 	switch (state) {
 	case AEQ_CREATED:
@@ -1918,7 +1967,7 @@ void irdma_ctrl_deinit_hw(struct irdma_pci_f *rf)
 	case HW_RSRC_INITIALIZED:
 	case HMC_OBJS_CREATED:
 		irdma_del_hmc_objects(&rf->sc_dev, rf->sc_dev.hmc_info, true,
-				      rf->reset, rf->rdma_ver);
+				      READ_ONCE(rf->reset), rf->rdma_ver);
 		fallthrough;
 	case CQP_CREATED:
 		irdma_destroy_cqp(rf);
@@ -2234,6 +2283,9 @@ void irdma_cqp_ce_handler(struct irdma_pci_f *rf, struct irdma_sc_cq *cq)
 	unsigned long flags;
 	int ret;
 
+	if (irdma_pci_unreachable(rf))
+		return;
+
 	do {
 		memset(&info, 0, sizeof(info));
 		spin_lock_irqsave(&rf->cqp.compl_lock, flags);
@@ -2270,7 +2322,7 @@ void irdma_cqp_ce_handler(struct irdma_pci_f *rf, struct irdma_sc_cq *cq)
 		cqe_count++;
 	} while (1);
 
-	if (cqe_count) {
+	if (cqe_count && !irdma_pci_unreachable(rf)) {
 		irdma_process_bh(dev);
 		irdma_sc_ccq_arm(cq);
 	}
diff --git a/drivers/infiniband/hw/irdma/i40iw_if.c b/drivers/infiniband/hw/irdma/i40iw_if.c
index 4ff3ad7856aa..03b98b02ee5f 100644
--- a/drivers/infiniband/hw/irdma/i40iw_if.c
+++ b/drivers/infiniband/hw/irdma/i40iw_if.c
@@ -55,7 +55,8 @@ static void i40iw_close(struct i40e_info *cdev_info, struct i40e_client *client,
 
 	iwdev = to_iwdev(ibdev);
 	if (reset)
-		iwdev->rf->reset = true;
+		WRITE_ONCE(iwdev->rf->reset, true);
+	irdma_latch_pci_unreachable(iwdev->rf);
 
 	iwdev->iw_status = 0;
 	irdma_port_ibevent(iwdev);
diff --git a/drivers/infiniband/hw/irdma/icrdma_if.c b/drivers/infiniband/hw/irdma/icrdma_if.c
index f405ef761f84..a719e0273434 100644
--- a/drivers/infiniband/hw/irdma/icrdma_if.c
+++ b/drivers/infiniband/hw/irdma/icrdma_if.c
@@ -13,6 +13,7 @@ static void icrdma_prep_tc_change(struct irdma_device *iwdev)
 	wait_event_timeout(iwdev->suspend_wq,
 			   !atomic_read(&iwdev->vsi.qp_suspend_reqs),
 			   msecs_to_jiffies(IRDMA_EVENT_TIMEOUT_MS));
+	irdma_latch_pci_unreachable(iwdev->rf);
 	irdma_ws_reset(&iwdev->vsi);
 }
 
@@ -75,6 +76,11 @@ static void icrdma_iidc_event_handler(struct iidc_rdma_core_dev_info *cdev_info,
 				l2params.num_tc > 1 && !l2params.dscp_mode;
 		irdma_change_l2params(&iwdev->vsi, &l2params);
 	} else if (*event->type & BIT(IIDC_RDMA_EVENT_CRIT_ERR)) {
+		bool reset = false;
+
+		if (irdma_latch_pci_unreachable(iwdev->rf))
+			return;
+
 		ibdev_warn(&iwdev->ibdev, "ICE OICR event notification: oicr = 0x%08x\n",
 			   event->reg);
 		if (event->reg & IRDMAPFINT_OICR_PE_CRITERR_M) {
@@ -85,7 +91,8 @@ static void icrdma_iidc_event_handler(struct iidc_rdma_core_dev_info *cdev_info,
 			if (pe_criterr != IRDMA_Q1_RESOURCE_ERR) {
 				ibdev_err(&iwdev->ibdev, "critical PE Error, GLPE_CRITERR=0x%08x\n",
 					  pe_criterr);
-				iwdev->rf->reset = true;
+				WRITE_ONCE(iwdev->rf->reset, true);
+				reset = true;
 			} else {
 				ibdev_warn(&iwdev->ibdev, "Q1 Resource Check\n");
 			}
@@ -100,9 +107,10 @@ static void icrdma_iidc_event_handler(struct iidc_rdma_core_dev_info *cdev_info,
 		}
 		if (event->reg & IRDMAPFINT_OICR_PE_PUSH_M) {
 			ibdev_err(&iwdev->ibdev, "PE Push Error\n");
-			iwdev->rf->reset = true;
+			WRITE_ONCE(iwdev->rf->reset, true);
+			reset = true;
 		}
-		if (iwdev->rf->reset)
+		if (reset && !irdma_latch_pci_unreachable(iwdev->rf))
 			iwdev->rf->gen_ops.request_reset(iwdev->rf);
 	}
 }
@@ -147,13 +155,18 @@ static void icrdma_lan_unregister_qset(struct irdma_sc_vsi *vsi,
 	struct iidc_rdma_core_dev_info *cdev_info = iwdev->rf->cdev;
 	struct iidc_rdma_qset_params qset = {};
 
+	if (irdma_pci_unreachable(iwdev->rf))
+		return;
+
 	qset.qs_handle = tc_node->qs_handle;
 	qset.tc = tc_node->traffic_class;
 	qset.vport_id = vsi->vsi_idx;
 	qset.teid = tc_node->l2_sched_node_id;
 
-	if (ice_del_rdma_qset(cdev_info, &qset))
+	if (ice_del_rdma_qset(cdev_info, &qset)) {
+		irdma_latch_pci_unreachable(iwdev->rf);
 		ibdev_dbg(&iwdev->ibdev, "WS: LAN free_res for rdma qset failed.\n");
+	}
 }
 
 /**
@@ -321,7 +334,8 @@ static void icrdma_remove(struct auxiliary_device *aux_dev)
 	struct irdma_pci_f *rf = iwdev->rf;
 	u8 rdma_ver = rf->rdma_ver;
 
-	ice_rdma_update_vsi_filter(cdev_info, iwdev->vsi_num, false);
+	if (!irdma_latch_pci_unreachable(rf))
+		ice_rdma_update_vsi_filter(cdev_info, iwdev->vsi_num, false);
 	irdma_ib_unregister_device(iwdev);
 	icrdma_deinit_interrupts(rf, cdev_info);
 	mutex_destroy(&rf->ah_tbl_lock);
diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infiniband/hw/irdma/ig3rdma_if.c
index b3e49e5bef10..a5a8c8efd009 100644
--- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
+++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c
@@ -11,23 +11,28 @@ static void ig3rdma_idc_core_event_handler(struct iidc_rdma_core_dev_info *cdev_
 	struct irdma_pci_f *rf = auxiliary_get_drvdata(cdev_info->adev);
 
 	if (*event->type & BIT(IIDC_RDMA_EVENT_WARN_RESET)) {
-		rf->reset = true;
-		rf->sc_dev.vchnl_up = false;
+		WRITE_ONCE(rf->reset, true);
+		WRITE_ONCE(rf->sc_dev.vchnl_up, false);
 	}
 }
 
 int ig3rdma_vchnl_send_sync(struct irdma_sc_dev *dev, u8 *msg, u16 len,
 			    u8 *recv_msg, u16 *recv_len)
 {
-	struct iidc_rdma_core_dev_info *cdev_info = dev_to_rf(dev)->cdev;
+	struct irdma_pci_f *rf = dev_to_rf(dev);
+	struct iidc_rdma_core_dev_info *cdev_info = rf->cdev;
 	int ret;
 
+	if (irdma_pci_unreachable(rf))
+		return -EBUSY;
+
 	ret = idpf_idc_rdma_vc_send_sync(cdev_info, msg, len, recv_msg,
 					 recv_len);
 	if (ret == -ETIMEDOUT) {
 		ibdev_err(&(dev_to_rf(dev)->iwdev->ibdev),
 			  "Virtual channel Req <-> Resp completion timeout\n");
-		dev->vchnl_up = false;
+		irdma_latch_pci_unreachable(rf);
+		WRITE_ONCE(dev->vchnl_up, false);
 	}
 
 	return ret;
@@ -211,6 +216,8 @@ static void ig3rdma_core_remove(struct auxiliary_device *aux_dev)
 	struct iidc_rdma_core_dev_info *cdev_info = idc_adev->cdev_info;
 	struct irdma_pci_f *rf = auxiliary_get_drvdata(aux_dev);
 
+	irdma_latch_pci_unreachable(rf);
+
 	idpf_idc_vport_dev_ctrl(cdev_info, false);
 	irdma_ctrl_deinit_hw(rf);
 	ig3rdma_decfg_rf(rf);
diff --git a/drivers/infiniband/hw/irdma/main.c b/drivers/infiniband/hw/irdma/main.c
index 106915b51e7c..4a924032d523 100644
--- a/drivers/infiniband/hw/irdma/main.c
+++ b/drivers/infiniband/hw/irdma/main.c
@@ -129,6 +129,8 @@ static void ig3rdma_vport_remove(struct auxiliary_device *aux_dev)
 		container_of(aux_dev, struct iidc_rdma_vport_auxiliary_dev, adev);
 	struct irdma_device *iwdev = auxiliary_get_drvdata(aux_dev);
 
+	irdma_latch_pci_unreachable(iwdev->rf);
+
 	ibdev_dbg(&iwdev->ibdev,
 		  "INIT: Gen[%d] dev_name = %s, core_dev_name = %s, netdev=%s\n",
 		  iwdev->rf->rdma_ver, dev_name(&aux_dev->dev),
diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 0254cd925ab9..7708d7287284 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -24,6 +24,7 @@
 #include <linux/slab.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
+#include <linux/timekeeping.h>
 #include <linux/crc32c.h>
 #include <linux/kthread.h>
 #ifndef CONFIG_64BIT
@@ -259,6 +260,7 @@ struct irdma_gen_ops {
 
 struct irdma_pci_f {
 	bool reset;
+	bool pci_unreachable;
 	bool rsrc_created:1;
 	bool msix_shared:1;
 	bool hwqp1_rsvd:1;
@@ -332,6 +334,7 @@ struct irdma_pci_f {
 	struct msix_entry *msix_entries;
 	struct irdma_dma_mem obj_mem;
 	struct irdma_dma_mem obj_next;
+	atomic64_t next_pci_probe_ns;
 	atomic_t vchnl_msgs;
 	wait_queue_head_t vchnl_waitq;
 	struct workqueue_struct *cqp_cmpl_wq;
@@ -564,7 +567,6 @@ int irdma_ah_cqp_op(struct irdma_pci_f *rf, struct irdma_sc_ah *sc_ah, u8 cmd,
 		    bool wait,
 		    void (*callback_fcn)(struct irdma_cqp_request *cqp_request),
 		    void *cb_param);
-void irdma_gsi_ud_qp_ah_cb(struct irdma_cqp_request *cqp_request);
 int irdma_inetaddr_event(struct notifier_block *notifier, unsigned long event,
 			 void *ptr);
 int irdma_inet6addr_event(struct notifier_block *notifier, unsigned long event,
@@ -576,4 +578,89 @@ int irdma_netdevice_event(struct notifier_block *notifier, unsigned long event,
 void irdma_add_ip(struct irdma_device *iwdev);
 void cqp_compl_worker(struct work_struct *work);
 void irdma_log_invalid_mtu(u16 mtu, struct irdma_sc_dev *dev);
+
+/*
+ * Fast cached check for hot, atomic, and per-register paths. Coarse teardown,
+ * error, and timeout boundaries probe and latch unreachability via
+ * irdma_latch_pci_unreachable().
+ *
+ * Acquire-paired with smp_store_release() in irdma_latch_pci_unreachable() so
+ * callers that observe unreachability also see rf->reset == true and
+ * rf->sc_dev.vchnl_up == false.
+ */
+static inline bool irdma_pci_unreachable(const struct irdma_pci_f *rf)
+{
+	/* Pairs with smp_store_release() in irdma_latch_pci_unreachable(). */
+	return smp_load_acquire(&rf->pci_unreachable);
+}
+
+/*
+ * A frozen channel alone does not mean the device is gone: in AER-only
+ * recovery the link stays up and the device can still DMA until it is
+ * reset, so its queues must be destroyed normally. Probe the function
+ * directly with pci_device_is_present() (which checks the PF for a VF) so
+ * unreachable devices are caught even if error_state is still
+ * pci_channel_io_normal (for example, when DPC hits while driver remove
+ * already holds device_lock()). Once latched, publish rf->reset and
+ * !sc_dev.vchnl_up before releasing pci_unreachable so no new CQP or
+ * virtual channel commands are issued and concurrent readers observe
+ * consistent state without issuing config reads.
+ */
+static inline bool irdma_latch_pci_unreachable(struct irdma_pci_f *rf)
+{
+	struct pci_dev *pdev = rf->pcidev;
+
+	if (irdma_pci_unreachable(rf))
+		return true;
+
+	if (!pdev || pci_device_is_present(pdev))
+		return false;
+
+	WRITE_ONCE(rf->reset, true);
+	WRITE_ONCE(rf->sc_dev.vchnl_up, false);
+	/* Publish reset/vchnl_up before pci_unreachable. */
+	smp_store_release(&rf->pci_unreachable, true);
+	return true;
+}
+
+#define IRDMA_PCI_PROBE_INTERVAL_NS	(100 * NSEC_PER_MSEC)
+
+/*
+ * Rate-limited PCI presence probe shared across all CQP waiters on @rf so
+ * concurrent waiters on a stalled or resetting device issue at most one config
+ * read per IRDMA_PCI_PROBE_INTERVAL_NS.  Uses ktime_get_mono_fast_ns() so it
+ * is safe in atomic and IRQ-disabled contexts without taking timekeeping locks.
+ */
+static inline bool irdma_latch_pci_unreachable_ratelimited(struct irdma_pci_f *rf)
+{
+	s64 now, next;
+
+	if (irdma_pci_unreachable(rf))
+		return true;
+
+	now = ktime_get_mono_fast_ns();
+	next = atomic64_read(&rf->next_pci_probe_ns);
+	if (now < next)
+		return false;
+
+	if (!atomic64_try_cmpxchg(&rf->next_pci_probe_ns, &next,
+				  now + IRDMA_PCI_PROBE_INTERVAL_NS))
+		return irdma_pci_unreachable(rf);
+
+	return irdma_latch_pci_unreachable(rf);
+}
+
+/*
+ * Synchronize with irdma_process_bh() after observing pci_unreachable so no
+ * queued CQP request can still be dequeued and executed after a synchronous
+ * waiter returns -ENODEV and frees caller-owned objects.
+ */
+static inline void irdma_sync_cqp_bh(struct irdma_pci_f *rf)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&rf->sc_dev.cqp_lock, flags);
+	spin_unlock_irqrestore(&rf->sc_dev.cqp_lock, flags);
+}
+
 #endif /* IRDMA_MAIN_H */
diff --git a/drivers/infiniband/hw/irdma/puda.c b/drivers/infiniband/hw/irdma/puda.c
index 4f1a8c97faf1..c5e030df2f5b 100644
--- a/drivers/infiniband/hw/irdma/puda.c
+++ b/drivers/infiniband/hw/irdma/puda.c
@@ -919,6 +919,9 @@ void irdma_puda_dele_rsrc(struct irdma_sc_vsi *vsi, enum puda_rsrc_type type,
 		return;
 	}
 
+	if (!rsrc)
+		return;
+
 	switch (rsrc->cmpl) {
 	case PUDA_HASH_CRC_COMPLETE:
 	case PUDA_QP_CREATED:
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index 3efc4125bb59..d05364c2f1cf 100644
--- a/drivers/infiniband/hw/irdma/utils.c
+++ b/drivers/infiniband/hw/irdma/utils.c
@@ -607,6 +607,11 @@ static int irdma_wait_event(struct irdma_pci_f *rf,
 
 	cqp_timeout.compl_cqp_cmds = atomic64_read(&rf->sc_dev.cqp->completed_ops);
 	do {
+		if (irdma_pci_unreachable(rf)) {
+			irdma_sync_cqp_bh(rf);
+			return -ENODEV;
+		}
+
 		irdma_cqp_ce_handler(rf, &rf->ccq.sc_cq);
 		if (wait_for_completion_timeout(&cqp_request->comp,
 					msecs_to_jiffies(CQP_COMPL_WAIT_TIME_MS)))
@@ -622,11 +627,22 @@ static int irdma_wait_event(struct irdma_pci_f *rf,
 
 		irdma_check_cqp_progress(&cqp_timeout, &rf->sc_dev);
 
-		if (cqp_timeout.count < timeout_threshold)
+		if (cqp_timeout.count < timeout_threshold) {
+			if (cqp_timeout.count &&
+			    irdma_latch_pci_unreachable_ratelimited(rf)) {
+				irdma_sync_cqp_bh(rf);
+				return -ENODEV;
+			}
 			continue;
+		}
+
+		if (irdma_latch_pci_unreachable(rf)) {
+			irdma_sync_cqp_bh(rf);
+			return -ENODEV;
+		}
 
-		if (!rf->reset) {
-			rf->reset = true;
+		if (!READ_ONCE(rf->reset)) {
+			WRITE_ONCE(rf->reset, true);
 			rf->gen_ops.request_reset(rf);
 		}
 		return -ETIMEDOUT;
@@ -639,8 +655,9 @@ static int irdma_wait_event(struct irdma_pci_f *rf,
 			if (cqp_request->compl_info.min_err_code == 0x8002)
 				err_code = -EBUSY;
 			else if (cqp_request->compl_info.min_err_code == 0x8029) {
-				if (!rf->reset) {
-					rf->reset = true;
+				if (!irdma_latch_pci_unreachable(rf) &&
+				    !READ_ONCE(rf->reset)) {
+					WRITE_ONCE(rf->reset, true);
 					rf->gen_ops.request_reset(rf);
 				}
 			}
@@ -749,7 +766,9 @@ int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 	int status;
 	bool put_cqp_request = true;
 
-	if (rf->reset)
+	if (irdma_pci_unreachable(rf))
+		return -ENODEV;
+	if (READ_ONCE(rf->reset))
 		return -EBUSY;
 
 	irdma_get_cqp_request(cqp_request);
@@ -1644,10 +1663,13 @@ static void irdma_hw_stats_timeout(struct timer_list *t)
 		timer_container_of(pf_devstat, t, stats_timer);
 	struct irdma_sc_vsi *sc_vsi = pf_devstat->vsi;
 
-	if (sc_vsi->dev->hw_attrs.uk_attrs.hw_rev >= IRDMA_GEN_2)
+	if (sc_vsi->dev->hw_attrs.uk_attrs.hw_rev >= IRDMA_GEN_2) {
 		irdma_cqp_gather_stats_cmd(sc_vsi->dev, sc_vsi->pestat, false);
-	else
+	} else {
+		if (irdma_latch_pci_unreachable(dev_to_rf(sc_vsi->dev)))
+			return;
 		irdma_cqp_gather_stats_gen1(sc_vsi->dev, sc_vsi->pestat);
+	}
 
 	mod_timer(&pf_devstat->stats_timer,
 		  jiffies + msecs_to_jiffies(STATS_TIMER_DELAY));
@@ -1703,6 +1725,9 @@ void irdma_cqp_gather_stats_gen1(struct irdma_sc_dev *dev,
 	u64 new_val;
 	u16 i;
 
+	if (irdma_pci_unreachable(dev_to_rf(dev)))
+		return;
+
 	stats_inst_offset_32 = (pestat->gather_info.use_stats_inst) ?
 				pestat->gather_info.stats_inst_index :
 				pestat->hw->hmc.hmc_fn_id;
@@ -2081,20 +2106,6 @@ void irdma_puda_free_ah(struct irdma_sc_dev *dev, struct irdma_sc_ah *ah)
 	kfree(ah);
 }
 
-/**
- * irdma_gsi_ud_qp_ah_cb - callback after creation of AH for GSI/ID QP
- * @cqp_request: pointer to cqp_request of create AH
- */
-void irdma_gsi_ud_qp_ah_cb(struct irdma_cqp_request *cqp_request)
-{
-	struct irdma_sc_ah *sc_ah = cqp_request->param;
-
-	if (!cqp_request->compl_info.op_ret_val)
-		sc_ah->ah_info.ah_valid = true;
-	else
-		sc_ah->ah_info.ah_valid = false;
-}
-
 /**
  * irdma_prm_add_pble_mem - add moemory to pble resources
  * @pprm: pble resource manager
diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 9cc1b65eea26..e9369f52ad93 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -586,7 +586,7 @@ static void _irdma_destroy_qp(struct ib_qp *ibqp)
 	}
 
 	irdma_qp_rem_ref(&iwqp->ibqp);
-	if (!iwdev->rf->reset)
+	if (!READ_ONCE(iwdev->rf->reset))
 		wait_for_completion(&iwqp->free_qp);
 	irdma_free_lsmm_rsrc(iwqp);
 	irdma_cqp_qp_destroy_cmd(&iwdev->rf->sc_dev, &iwqp->sc_qp);
@@ -3719,8 +3719,9 @@ static void irdma_umem_dmabuf_revoke(void *priv)
 		struct irdma_device *iwdev = to_iwdev(iwmr->ibmr.device);
 
 		ibdev_err(&iwdev->ibdev, "dmabuf mr revoke failed %d", err);
-		if (!iwdev->rf->reset) {
-			iwdev->rf->reset = true;
+		if (!irdma_latch_pci_unreachable(iwdev->rf) &&
+		    !READ_ONCE(iwdev->rf->reset)) {
+			WRITE_ONCE(iwdev->rf->reset, true);
 			iwdev->rf->gen_ops.request_reset(iwdev->rf);
 		}
 	}
@@ -5188,38 +5189,118 @@ static int irdma_detach_mcast(struct ib_qp *ibqp, union ib_gid *ibgid, u16 lid)
 	return 0;
 }
 
-static int irdma_create_hw_ah(struct irdma_device *iwdev, struct irdma_ah *ah, bool sleep)
+static void irdma_ah_create_atomic_cb(struct irdma_cqp_request *cqp_request)
+{
+	complete_all(&cqp_request->comp);
+}
+
+#define IRDMA_AH_POLL_CHECK_MASK	0xfff
+
+struct irdma_ah_poll_state {
+	struct irdma_cqp_timeout cqp_timeout;
+	unsigned int polls;
+};
+
+static void irdma_poll_ah_cqp(struct irdma_pci_f *rf,
+			      struct irdma_ah_poll_state *state)
+{
+	irdma_cqp_ce_handler(rf, &rf->ccq.sc_cq);
+	if (!(++state->polls & IRDMA_AH_POLL_CHECK_MASK)) {
+		irdma_check_cqp_progress(&state->cqp_timeout, &rf->sc_dev);
+		if (state->cqp_timeout.count)
+			irdma_latch_pci_unreachable_ratelimited(rf);
+	}
+}
+
+static int irdma_create_hw_ah_atomic(struct irdma_device *iwdev,
+				     struct irdma_ah *ah)
 {
 	struct irdma_pci_f *rf = iwdev->rf;
+	const u64 tmout_ms = irdma_get_timeout_threshold(&rf->sc_dev) *
+		CQP_COMPL_WAIT_TIME_MS;
+	struct irdma_ah_poll_state poll_state = {};
+	struct irdma_cqp_request *cqp_request;
+	struct cqp_cmds_info *cqp_info;
 	int err;
 
-	err = irdma_alloc_rsrc(rf, rf->allocated_ahs, rf->max_ah, &ah->sc_ah.ah_info.ah_idx,
-			       &rf->next_ah);
-	if (err)
-		return err;
+	cqp_request = irdma_alloc_and_get_cqp_request(&rf->cqp, false);
+	if (!cqp_request)
+		return -ENOMEM;
 
-	err = irdma_ah_cqp_op(rf, &ah->sc_ah, IRDMA_OP_AH_CREATE, sleep,
-			      irdma_gsi_ud_qp_ah_cb, &ah->sc_ah);
+	if (cqp_request->dynamic)
+		init_completion(&cqp_request->comp);
 
+	cqp_info = &cqp_request->info;
+	cqp_info->cqp_cmd = IRDMA_OP_AH_CREATE;
+	cqp_info->post_sq = 1;
+	cqp_info->in.u.ah_create.info = ah->sc_ah.ah_info;
+	cqp_info->in.u.ah_create.scratch = (uintptr_t)cqp_request;
+	cqp_info->in.u.ah_create.cqp = &rf->cqp.sc_cqp;
+	cqp_request->callback_fcn = irdma_ah_create_atomic_cb;
+
+	err = irdma_handle_cqp_op(rf, cqp_request);
 	if (err) {
 		ibdev_dbg(&iwdev->ibdev, "VERBS: CQP-OP Create AH fail");
-		goto err_ah_create;
+		goto out_put;
+	}
+
+	poll_state.cqp_timeout.compl_cqp_cmds =
+		atomic64_read(&rf->sc_dev.cqp->completed_ops);
+	if (poll_timeout_us_atomic(irdma_poll_ah_cqp(rf, &poll_state),
+				   completion_done(&cqp_request->comp) ||
+				   irdma_pci_unreachable(rf),
+				   1, tmout_ms * USEC_PER_MSEC, false)) {
+		if (irdma_latch_pci_unreachable(rf)) {
+			irdma_sync_cqp_bh(rf);
+			err = -ENODEV;
+		} else {
+			ibdev_dbg(&iwdev->ibdev, "VERBS: CQP create AH timed out");
+			err = -ETIMEDOUT;
+		}
+		goto out_put;
 	}
 
-	if (!sleep) {
-		const u64 tmout_ms = irdma_get_timeout_threshold(&rf->sc_dev) *
-			CQP_COMPL_WAIT_TIME_MS;
+	if (!completion_done(&cqp_request->comp)) {
+		irdma_sync_cqp_bh(rf);
+		err = -ENODEV;
+		goto out_put;
+	}
 
-		if (poll_timeout_us_atomic(irdma_cqp_ce_handler(rf,
-								&rf->ccq.sc_cq),
-					   ah->sc_ah.ah_info.ah_valid, 1,
-					   tmout_ms * USEC_PER_MSEC, false)) {
-			ibdev_dbg(&iwdev->ibdev,
-				  "VERBS: CQP create AH timed out");
-			err = -ETIMEDOUT;
+	if (cqp_request->compl_info.error || cqp_request->compl_info.op_ret_val) {
+		err = -EIO;
+		goto out_put;
+	}
+
+	ah->sc_ah.ah_info.ah_valid = true;
+
+out_put:
+	irdma_put_cqp_request(&rf->cqp, cqp_request);
+	return err;
+}
+
+static int irdma_create_hw_ah(struct irdma_device *iwdev, struct irdma_ah *ah, bool sleep)
+{
+	struct irdma_pci_f *rf = iwdev->rf;
+	int err;
+
+	err = irdma_alloc_rsrc(rf, rf->allocated_ahs, rf->max_ah, &ah->sc_ah.ah_info.ah_idx,
+			       &rf->next_ah);
+	if (err)
+		return err;
+
+	if (sleep) {
+		err = irdma_ah_cqp_op(rf, &ah->sc_ah, IRDMA_OP_AH_CREATE, true,
+				      NULL, NULL);
+		if (err) {
+			ibdev_dbg(&iwdev->ibdev, "VERBS: CQP-OP Create AH fail");
 			goto err_ah_create;
 		}
+	} else {
+		err = irdma_create_hw_ah_atomic(iwdev, ah);
+		if (err)
+			goto err_ah_create;
 	}
+
 	return 0;
 
 err_ah_create:
diff --git a/drivers/infiniband/hw/irdma/virtchnl.c b/drivers/infiniband/hw/irdma/virtchnl.c
index 16ad27247527..e24c0853d72d 100644
--- a/drivers/infiniband/hw/irdma/virtchnl.c
+++ b/drivers/infiniband/hw/irdma/virtchnl.c
@@ -64,7 +64,7 @@ static struct vchnl_regfld_map_elem vchnl_regfld_map[] = {
 int irdma_sc_vchnl_init(struct irdma_sc_dev *dev,
 			struct irdma_vchnl_init_info *info)
 {
-	dev->vchnl_up = true;
+	WRITE_ONCE(dev->vchnl_up, true);
 	dev->privileged = info->privileged;
 	dev->is_pf = info->is_pf;
 	dev->hw_attrs.uk_attrs.hw_rev = info->hw_rev;
@@ -207,7 +207,7 @@ int irdma_vchnl_req_get_reg_layout(struct irdma_sc_dev *dev)
 	u32 rindex;
 	int ret;
 
-	if (!dev->vchnl_up)
+	if (!READ_ONCE(dev->vchnl_up))
 		return -EBUSY;
 
 	info.op_code = IRDMA_VCHNL_OP_GET_REG_LAYOUT;
@@ -327,7 +327,7 @@ int irdma_vchnl_req_add_vport(struct irdma_sc_dev *dev, u16 vport_id,
 	struct irdma_vchnl_req_init_info info = { 0 };
 	int ret, i;
 
-	if (!dev->vchnl_up)
+	if (!READ_ONCE(dev->vchnl_up))
 		return -EBUSY;
 
 	info.op_code = IRDMA_VCHNL_OP_ADD_VPORT;
@@ -356,7 +356,7 @@ int irdma_vchnl_req_del_vport(struct irdma_sc_dev *dev, u16 vport_id, u32 qp1_id
 	struct irdma_vchnl_req_init_info info = { 0 };
 	struct irdma_vchnl_req_vport_info req_vport = { 0 };
 
-	if (!dev->vchnl_up)
+	if (!READ_ONCE(dev->vchnl_up))
 		return -EBUSY;
 
 	info.op_code = IRDMA_VCHNL_OP_DEL_VPORT;
@@ -382,7 +382,7 @@ int irdma_vchnl_req_aeq_vec_map(struct irdma_sc_dev *dev, u32 v_idx)
 	u16 qvl_size, num_vectors = 1;
 	int ret;
 
-	if (!dev->vchnl_up)
+	if (!READ_ONCE(dev->vchnl_up))
 		return -EBUSY;
 
 	qvl_size = struct_size(qvl, qv_info, num_vectors);
@@ -423,7 +423,7 @@ int irdma_vchnl_req_ceq_vec_map(struct irdma_sc_dev *dev, u16 ceq_id, u32 v_idx)
 	u16 qvl_size, num_vectors = 1;
 	int ret;
 
-	if (!dev->vchnl_up)
+	if (!READ_ONCE(dev->vchnl_up))
 		return -EBUSY;
 
 	qvl_size = struct_size(qvl, qv_info, num_vectors);
@@ -462,7 +462,7 @@ int irdma_vchnl_req_get_ver(struct irdma_sc_dev *dev, u16 ver_req, u32 *ver_res)
 	struct irdma_vchnl_req_init_info info = {};
 	int ret;
 
-	if (!dev->vchnl_up)
+	if (!READ_ONCE(dev->vchnl_up))
 		return -EBUSY;
 
 	info.op_code = IRDMA_VCHNL_OP_GET_VER;
@@ -495,7 +495,7 @@ int irdma_vchnl_req_get_hmc_fcn(struct irdma_sc_dev *dev)
 	struct irdma_vchnl_req_init_info info = {};
 	int ret;
 
-	if (!dev->vchnl_up)
+	if (!READ_ONCE(dev->vchnl_up))
 		return -EBUSY;
 
 	info.op_code = IRDMA_VCHNL_OP_GET_HMC_FCN;
@@ -534,7 +534,7 @@ int irdma_vchnl_req_put_hmc_fcn(struct irdma_sc_dev *dev)
 {
 	struct irdma_vchnl_req_init_info info = {};
 
-	if (!dev->vchnl_up)
+	if (!READ_ONCE(dev->vchnl_up))
 		return -EBUSY;
 
 	info.op_code = IRDMA_VCHNL_OP_PUT_HMC_FCN;
@@ -552,7 +552,7 @@ int irdma_vchnl_req_get_caps(struct irdma_sc_dev *dev)
 	struct irdma_vchnl_req_init_info info = {};
 	int ret;
 
-	if (!dev->vchnl_up)
+	if (!READ_ONCE(dev->vchnl_up))
 		return -EBUSY;
 
 	info.op_code = IRDMA_VCHNL_OP_GET_RDMA_CAPS;
