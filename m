Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171661;
	b=QrSIdbR70QQ/9GmxYWdoHukrYX6Jev11KA58EDG/d5zjBrQDQUFcKbykpCWq28ZCqefE
	 ZiVdxXgf00yIHTyxoShK0pceKVjGge0xMuNhvyChl4t7U1ENEwWx8vJqwUB+qFoGZyOzl
	 iJKmvFF8n1sFFXVoDasBv+soDaby8frsulO6+bOJ+PcW3/u9TRJ6UEOtkC4vOLl9QI7hN
	 HoHSclsQI3Ua8ZMzIm8x4kP4qciQTLQZk2RzsMY856RFOeaMVrzo+2F/0LyQshYNWUc6J
	 CPOK/OLIrSWbxkmgmrLoobzeGwLtvk5gi+YSySV0nrB5SDrGUyG+fn1CDWMSM5x4qIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171661;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=ea5K4JziepSHkoaWLN3oqSgXpyQwZPSDcLFsWWPnGsA=;
	b=IeL/qkugITbmdLO1QV402FtlETxvUrs/X86XrUmQfuQ5gawh4/2APesM7f1RtSXOaIhq
	 rBUMl6Up96/32SLIuM1OpkWKJ6BLlasvC5I3iOUiIvT8hHchb/mZ3Y0E+JZuXTGZpSwMn
	 MvHJqC5C4wWO2jvcvJKvwKZx6z2TciqqtfyL3aXhkDRKIUx0+kHoKDn7OifThS1CxOrlL
	 mfijDyntr1iHezHu8nAXfLHkc4po/eLDGiIirKTeUFgz/dJN9uYeBXQ5EbyYTXaxVfPWz
	 xR6NP0K788V3CehiJEpw5k30dD444wG2jUwE+IKORewGBbid0xhjqg+7CvxvsSiMcEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lrptU5N5;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE823606A31D;
	Sun, 13 Dec 2026 14:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE823606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lrptU5N5
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id A46F520B7167;
	Sun, 13 Dec 2026 06:20:47 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com A46F520B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797171648;
	bh=ea5K4JziepSHkoaWLN3oqSgXpyQwZPSDcLFsWWPnGsA=;
	h=From:To:Cc:Subject:Date:From;
	b=lrptU5N5rz6JEm05kiCOHdiDQZH/hgvln42JIcTmWraOXKPAbdMATwsgYAwLob+QP
	 AfhGqHoC/GbWT/XAAQ4qj4munSu/z+74yhVOYxt5sbBsmIfQ/Muqpm1hC+2cNmjG/8
	 BhxXhlQGZAPI1e1IsYhpDoUjfxtGb791pXAPpZ5M=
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
Subject: [PATCH net-next v15 0/4] net: mana: concurrent HWC requests
Date: Sun, 13 Dec 2026 14:20:45 +0000
Message-ID: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.0@linux.microsoft.com>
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

Changes since v14:
- Simplify back to a 4-patch series modeled on the original design and
  drop the Fixes tags, retained-DMA leak and PCI service/rescan
  rework, host-clock timeout expiry, and synthetic success returns on
  timed-out RDMA destroy commands.
- Preserve fast-fail timeout cancellation in mana_serv_reset() so a
  servicing reset does not stall rtnl_lock() for a full HWC timeout,
  and keep mana_hwc_cancel_timeout() and mana_need_log() consistent.
- Serialize both TX and RX WQE posting on hwc_wq->lock, initialize
  the timeout query input from mana_hwc_get_timeout(), and place
  gc->hwc_lock off the hot gc->mana fields.
- Unify initial and fallback depth-1 bootstrap paths so both apply
  identical defaults when the PF omits a message size limit.
- Rebase onto current net-next (9cecd5856d2c).

Built all four commits across the MANA Ethernet and RDMA targets with
GCC 13.3.0 and Clang 18.1.3 (W=1, zero warnings), and verified strict
80-column checkpatch (0 errors, 0 warnings, 0 checks). Bounded host
ASan/UBSan tests covered SMC ownership/teardown, per-slot completion,
concurrent admission/quarantine/drain, timeout cancellation, RX WQE
serialization, doorbell bounds, and depth-1 fallback. No new hardware
or performance testing is claimed.

Previous revision:
https://lore.kernel.org/all/hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com/

Long Li (4):
  net: mana: track when the HWC has been handed to the PF
  net: mana: give each HWC message slot its own completion state
  net: mana: support concurrent HWC requests
  net: mana: add dynamic HWC queue depth with reinit path

 drivers/infiniband/hw/mana/main.c             |  12 +-
 .../net/ethernet/microsoft/mana/gdma_cdx.c    |   2 +
 .../net/ethernet/microsoft/mana/gdma_main.c   | 143 ++-
 .../net/ethernet/microsoft/mana/gdma_pci.c    |  10 +-
 .../net/ethernet/microsoft/mana/hw_channel.c  | 848 ++++++++++++++----
 .../net/ethernet/microsoft/mana/shm_channel.c |   7 +-
 include/net/mana/gdma.h                       |   9 +
 include/net/mana/hw_channel.h                 |  34 +-
 include/net/mana/shm_channel.h                |   2 +-
 9 files changed, 868 insertions(+), 199 deletions(-)


base-commit: 9cecd5856d2c3dae5f6b1b0b45fabdbf4ed256e2
-- 
2.43.0

