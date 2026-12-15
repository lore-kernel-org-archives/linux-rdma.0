Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330167;
	b=LKJkLI+EdpDj7r8froc698PTIkYspWj2v4u16M8qof2Y5fPlAseh6QsEZG11kkRUmoCj
	 4UW5E497A+YDkgxVEh0In1PDW1GDhvkhGJ/feEFu1eQiw8zUsiuTCRvr/zHmI1W7SHV/S
	 g7iZm19Amh9ZMWYo0BXzUrJ7M5heLxnQ6hlI6ZWpU+hR3qbSqd7b99tCFErGPPiylFEHz
	 /Swxl6qGoZFf2T1rIU3KPQrerxI7Nk0W8jl/PvhhaZjqHxYZ8GcdvXt74qVOWJX083DKS
	 iBksx8IIp78+NqSR+t7edpN3BcOdt5Y7uSBRnjWiO+JXEWilXljfPX4G1GaeX9ufy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330167;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=WeXJrqU7FvbVYgPFTv+XkdydtOSmokCdgpFkZNHseR8=;
	b=lH/8W82qEaPRLheMPOEo5rP5bgyX7Z18mXe3nzToljWIKWUYvZRky0JcMME22wdlSCof
	 vX5RE8KArUS2/ov/afMaeUMHb2O+uvBYQev71H56SW0mQl83uwLXIZdODQWEQegpda06J
	 FDHU/NkaGqAkveY3X2/cNAev6pQFmjygApND24hfpEigbNPxyURNaUzOQA4Uc9DPWML4r
	 XryE0Mq3c5lxyvlUUW9yBVJLFAd/7NNjj40vDd3lUS7Qda6/e3OU36ALngGXQdeauBjy6
	 P/F0msKG8f2SBrfxsL9KZpe1fX31sLOw822emCKKsY5CZSjLAmbzmQV4NURAuYRf7jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=UogUBR41;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A888606A31D;
	Tue, 15 Dec 2026 10:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A888606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=UogUBR41
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 22EC220B7166;
	Tue, 15 Dec 2026 02:22:39 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 22EC220B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797330160;
	bh=WeXJrqU7FvbVYgPFTv+XkdydtOSmokCdgpFkZNHseR8=;
	h=From:To:Cc:Subject:Date:From;
	b=UogUBR41yPIpgshCD0opdgWoeDA/XbJxyXulvG8wjQvE1GZ0si5wK1CbP6AMk0/ie
	 rtjmb6UECZbjD1L10lKvl5vSMsiIHMZr0gGHquPgrt/IXkd1NJpvLWtN1KtWFGU7u1
	 lbSU/+ko+fBDN/TCxgSphITS9uJfQVZ6ZEsy1i2U=
From: Wei Hu <weh@linux.microsoft.com>
To: longli@kernel.org,
	kotaranov@microsoft.com,
	kuba@kernel.org,
	davem@davemloft.net,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	shradhagupta@linux.microsoft.com,
	horms@kernel.org,
	ernis@linux.microsoft.com
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	weh@microsoft.com
Subject: [PATCH net-next v16 0/4] net: mana: concurrent HWC requests
Date: Tue, 15 Dec 2026 10:22:38 +0000
Message-ID: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0@linux.microsoft.com>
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

The MANA hardware channel currently operates at queue depth 1 even when
the PF advertises a larger depth. Reinitialize the HWC at the reported
depth and allow callers to submit HWC requests concurrently without
waiting for prior replies.

Changes since v15:
- Patch 1: Remove the redundant eq_fenced flag and always wait for an
  RCU grace period after unpublishing gc->cq_table or detaching the HWC
  CQ from its parent EQ, even if EQ IRQ deregistration returns early.
  Clear hwc->setup_active when mana_smc_read_response() observes a
  validated synchronous PF rejection (hdr.status != 0), while keeping it
  set on timeout or malformed SMC headers so teardown runs when PF state
  is ambiguous.
- Patch 3: Export mana_hwc_cancel_timeout() in the NET_MANA namespace to
  fix cross-module linkage with mana.ko and include <linux/export.h> in
  hw_channel.c. Extend hwc_rxq->lock in mana_hwc_post_rx_wqe() to cover
  req->sge and req->wqe_req setup as well as posting. Replace the
  broadcast slot waitqueue with a FIFO waiter list that hands freed
  slots directly to the oldest queued caller so waiters cannot be
  starved by new arrivals, while waking waiters on channel stop,
  cancellation, and timeout reductions.
- Patch 4: Defer HWC EQ IRQ registration until all HWC queues, buffers,
  and message limits are initialized, and guard mana_gd_destroy_eq()
  against unregistering an unregistered EQ. Gate GDMA_EQE_HWC_INIT_*
  processing on hwc_init_in_progress with reinit_completion() before
  IRQ registration so late or unexpected init events cannot corrupt a
  live channel. Normalize omitted (zero) PF message-size limits to the
  bootstrap defaults across comparison, rebuild validation, and runtime
  enforcement. Snapshot the bootstrap timeout after teardown so late
  HWC_DATA_CFG_HWC_TIMEOUT updates survive depth-1 fallback. Document
  the firmware wire-contract size-limit mapping (matching
  mana_hwc_init_queues()) and worst-case 4 KiB ring-sizing comments.
- Rebase onto current net-next (5522001ea087).

Built all four commits across the MANA Ethernet (gdma_core, mana,
mana_cdx) and RDMA (mana_ib) modules with GCC 13.3.0 and Clang 18.1.3
(W=1, full modpost, zero warnings), verified strict 80-column checkpatch
(0 errors, 0 warnings, 0 checks) and KBUILD_EXTRA_WARN=2
scripts/misc-check (0 MANA warnings across all four commits). Bounded
host ASan/UBSan tests (12 suites on both GCC and Clang) covered SMC
ownership/teardown (including synchronous PF rejection vs
timeout/malformed headers), unconditional CQ-detach RCU grace, per-slot
completion, concurrent FIFO handoff/starvation prevention/timeout
clamping/quarantine/drain, RX WQE setup/post lock serialization,
deferred EQ IRQ registration and init-event gating, doorbell bounds,
omitted-size normalization, and depth-1 fallback recovery and timeout
preservation. No new hardware or performance testing is claimed.

Previous revision:
https://lore.kernel.org/all/hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.0@linux.microsoft.com/

Long Li (4):
  net: mana: track when the HWC has been handed to the PF
  net: mana: give each HWC message slot its own completion state
  net: mana: support concurrent HWC requests
  net: mana: add dynamic HWC queue depth with reinit path

 drivers/infiniband/hw/mana/main.c             |  12 +-
 .../net/ethernet/microsoft/mana/gdma_cdx.c    |   2 +
 .../net/ethernet/microsoft/mana/gdma_main.c   | 193 +++-
 .../net/ethernet/microsoft/mana/gdma_pci.c    |  10 +-
 .../net/ethernet/microsoft/mana/hw_channel.c  | 987 +++++++++++++++---
 .../net/ethernet/microsoft/mana/shm_channel.c |  25 +-
 include/net/mana/gdma.h                       |  10 +
 include/net/mana/hw_channel.h                 |  35 +-
 include/net/mana/shm_channel.h                |   2 +-
 9 files changed, 1042 insertions(+), 234 deletions(-)


base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
-- 
2.43.0

