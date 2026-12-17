Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518425;
	b=aC6ta8n62SVGvunkGVLgoynhOsW+mz26V+wGuuFcVTPcjX9nC+XbEu4Zej4S3eJ4P7vi
	 e6wNm24oNlOKKuU/Dr0sequEUYngKMoBqhTMrQUP/Dvsqxtv8Gm5lfnlGyFMSokDV7k6D
	 ZNSQ7aS8kkftXot9O71Gik+7CfKSqsMY9yIBd28v2puRs35+o/apsR/le82FFkMJk9pZM
	 APWk+6eXcqceqxE8pnd080V+6vqqkbGz6x6n6HNPvOqEaxpBUUR+Do6PdpLnIoW+1ai2D
	 00/2SsmRfu9sHY9x8vtRCkBmovTSED0ZJWCDbZx9PxvsYq6gzCymPmKhWK/DmI3VkeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518425;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=gdPVKCL8OTTGWvq44IeO0egkeFQOvr/FdcrlK60CJ3M=;
	b=HQPtfBLtgCbsyfNwY+dAfTcLlrbMMXA7BJHK4Vu5HCFOdcxQvvSyISJWNagPANg5STOS
	 Y2FB85L+3rDQhl8x65twsGOZPWNBXkmZ9h5/RKMC6LZ0ksKKl7QGLM19eHomLkt8wWamn
	 kVgvNBjTO1/kxFIjsI5u9LfZFN07EuALFD1pVN35rI2ORGvOUTgwPbf6F40Iup/xrUVMw
	 4Og3rVrY5neS9n1E+E1BMgSZIMvaddlExvrh/AFwC7jeDoWYKqMVNLpcR9GNB3qk3hKQO
	 urdRKLou9p21nbvT1E4kPrf2oOgRuj/POJHcS+y07HrIR5s3H4FzXCOkNdU4rKN6H3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=R4v2pNoA;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D663F606A323;
	Thu, 17 Dec 2026 14:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D663F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=R4v2pNoA
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 6431720B716C;
	Thu, 17 Dec 2026 06:40:22 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6431720B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797518423;
	bh=gdPVKCL8OTTGWvq44IeO0egkeFQOvr/FdcrlK60CJ3M=;
	h=From:To:Cc:Subject:Date:From;
	b=R4v2pNoAz57Zge5e57T1e8krCFf5fmzbEyU79udiiqWOs16ja2qPVdybP7JZrahdt
	 0iRrTAaxPCDlSSBV2ylZZfuTsxHvXlOqTZowkjrUMKWwqAILc5SNKZR8KXCd6NPqJs
	 3BzxBtdX8St2+lb4hbbUC8FATlsODlMUstIkFMTI=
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
Subject: [PATCH net-next v17 0/4] net: mana: concurrent HWC requests
Date: Thu, 17 Dec 2026 14:40:16 +0000
Message-ID: <hwc-v17.47d894491436d81db492091cf21791e8.0@linux.microsoft.com>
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

Changes since v16:
- Patch 1: Have mana_gd_deregister_eq_irq() report whether it already
  completed an RCU grace period, collapse HWC teardown in
  mana_hwc_destroy_channel() to a single synchronize_rcu() (running a
  fallback grace period only if EQ IRQ deregistration did not already
  run one), and tighten the teardown comment and commit message so they
  do not claim synchronize_rcu() covers an early-return EQ unlink
  failure.
- Patch 2: Clarify the commit message to distinguish timeout handling
  (which still accepts a racing reply) from post failure (which
  withdraws the caller buffer and returns the transmit error).
- Patch 3: Keep healthy FIFO slot waiters waiting unboundedly
  (schedule()) while hwc->abandoned_msgs == 0 instead of failing with
  -EBUSY after a single hwc_timeout window, avoiding spurious -EBUSY
  under normal contention and after late-reply recovery when
  hwc_timeout has been reduced to 1 ms. Wake all queued waiters when
  abandoned_msgs transitions from 0 to non-zero so they switch
  immediately to bounded schedule_timeout() (-ETIMEDOUT), and return to
  unbounded waiting if a late reply brings abandoned_msgs back to 0.
  Have mana_hwc_set_timeout() return whether the timeout was actually
  updated so mana_gd_verify_vf_version() logs dev_dbg() only when the
  value changed.
- Patch 4: Reuse Patch 1's single-RCU teardown path in
  mana_hwc_teardown_queues(). Guard mana_ib_gd_create_dma_region()
  against a PF-reported max_req_msg_size smaller than a single-page
  CREATE_DMA_REGION or ADD_DMA_REGION_PAGES request header so unsigned
  subtraction cannot underflow.
- Rebase onto current net-next (e88a6476165f).

Built all four commits across the MANA Ethernet (gdma_core, mana,
mana_cdx) and RDMA (mana_ib) modules with GCC 13.3.0 and Clang 18.1.3
(W=1, full modpost, zero warnings), verified strict 80-column checkpatch
(0 errors, 0 warnings, 0 checks) and KBUILD_EXTRA_WARN=2
scripts/misc-check (0 MANA warnings across all four commits). Bounded
host ASan/UBSan tests (14 suites on both GCC and Clang) covered SMC
ownership/teardown, single-RCU EQ/CQ teardown, per-slot completion,
concurrent FIFO handoff (including unbounded healthy waits across long
contention and after late-reply recovery at hwc_timeout == 1, immediate
transition to bounded -ETIMEDOUT on abandonment, and return to
unbounded waiting on late reply), mana_hwc_set_timeout() update
reporting, RX WQE setup/post lock serialization, deferred EQ IRQ
registration and init-event gating, doorbell bounds, omitted-size
normalization, depth-1 fallback recovery and timeout preservation, and
mana_ib_gd_create_dma_region() minimum-size underflow rejection. No new
hardware or performance testing is claimed.

Previous revision:
https://lore.kernel.org/all/hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0@linux.microsoft.com/

Long Li (4):
  net: mana: track when the HWC has been handed to the PF
  net: mana: give each HWC message slot its own completion state
  net: mana: support concurrent HWC requests
  net: mana: add dynamic HWC queue depth with reinit path

 drivers/infiniband/hw/mana/main.c             |   16 +-
 .../net/ethernet/microsoft/mana/gdma_cdx.c    |    2 +
 .../net/ethernet/microsoft/mana/gdma_main.c   |  204 +++-
 .../net/ethernet/microsoft/mana/gdma_pci.c    |   10 +-
 .../net/ethernet/microsoft/mana/hw_channel.c  | 1008 ++++++++++++++---
 .../net/ethernet/microsoft/mana/shm_channel.c |   25 +-
 include/net/mana/gdma.h                       |   11 +
 include/net/mana/hw_channel.h                 |   35 +-
 include/net/mana/shm_channel.h                |    2 +-
 9 files changed, 1075 insertions(+), 238 deletions(-)


base-commit: e88a6476165f448f65b13e6a849fe1ff71779c40
-- 
2.43.0

