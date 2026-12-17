Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548071;
	b=fc+aguXxvhQR43jXfmCLr88FKIh7xlOd7TzZHPBmFcFBMjPEDqnkpUlTCLOxE5L+8Iul
	 80bdYkoOhIte0uHCcUcDtyq7CmZJMopl+zPs6J5xxt2m8lVW435A44tOzO7r3wxvIFQhM
	 flk5WmO26slyDvNPMMAA0fZiiszQJSOh2oOgzTMmaBlXxHO5xvhGXrZmJNnh2kT0QNlht
	 R2S1gmpkuqZZv9NktgCqY7dCciuWoQUGxF0+SK05LtkAkwhl9HeGcIloFcQBbqyvIUTI9
	 w1rDxRA7VqGm4Ek5FjooJWTf8Ul0IZ7QHQrE/Y0DF6HeihBOBjTjB95/xW6+eiU75gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=1FXpnxsfN6lovt1OtPolYDElA3+QegumAzU+Fu8wPdc=;
	b=UBWqhUTyJjCNOxMySP+pnu/Kpe07TZTfKpQ2jeIgCSpz1HFKKNstqGZCn9p+BaB09qOa
	 PNIuc0oSfcHNIF8fxDXwd8KxOHwpU2ynUHxzBneVHfqFNBj+mFPqsWd/tkB+fAm38tiOh
	 IPqmV24YOpOxmJ26puzX3mHLE6e6OgO50LkUEQKvCLRYJe0tFASmSye/miJUOAUnmxQgk
	 g7wv6OZbbAGrMqk8IbuYGrmYXvzMHLQHgeuGPTsglWv50277LApPuQEWff2Pbpfkjan7l
	 4XgYizKDdWAJGfgrpReklTPmlqubfnjN6n0lVsiFpTPb/au8nuLoSfxYQt/dMsutjFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fnB7hQD9;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DA0606A329
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 22:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DA0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fnB7hQD9
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso1076444a91.0
        for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 14:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548070; x=1798152870; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1FXpnxsfN6lovt1OtPolYDElA3+QegumAzU+Fu8wPdc=;
        b=fnB7hQD9m+9QtJntwfTXmx5VybD3pYpkVQDF7sQuvEUEd0U/bfeGckTvMNoCjuLnFW
         wzYZx/Xqt4DnK3hUUZul5RcuVY/MT38w2e3Cj9T43gTYoJTZ2pb9MxAYBc31QNiNkFVn
         5WAe9rNo5dx8QNUh5U0WGfU4xpWB3qCMb/q3GM33twn/huJKl6YZwwG6uXC0HTiHOzmq
         xTsTdTcuBIC678yeW8jQfGyDFiy1XoG3sigFELPipj7hMbP7Y7yaLXCKp93E6jc+aYoI
         lZfsxUaCoza8bC7eYziQVSI3E6ptcClRPBmJ2pT6x30FRIG+TeNDM7hNFjERAJKFlDVu
         q5mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548070; x=1798152870;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1FXpnxsfN6lovt1OtPolYDElA3+QegumAzU+Fu8wPdc=;
        b=sEjaSxwvgG4USiFe0a/Q3cKYbAN+JQOQ5rzVelHxFQ+fBvHbyPrPitRykpD0yWCaBn
         qdjp0sUIYbDAVDqtLwTMYy/eBTdhty5s5rybRRsdr25lqGwdYGl0JvOw2by5A8Ngmyse
         GNszUrc5manzxt1VlL8tSUvsRTBiF+f9WHgr1KECeW2Ehe7rLlctlkHM0F7i72+CC2wl
         fr+jfjkvHn/kq2VdghNr9a/6vgHbK/jqUn+t1AvHc7qybRKuenY3WJkwBWT5t7r+Hoe2
         httZZV6wmiISiHo0wFyg7jGKMTjtAmrTWdyBA48o/wpHSygkPdBFCDzVjUoQrkMVRg7A
         mcSQ==
X-Gm-Message-State: AB4q+uH5CejPCpqlVtBdh1Q/MeB+YKikB7X5AJfX0aEj8t6S+O1dCUta
	0HdzwDpuH+2qGwx7S/4rVpxrH39wFsBEOGoxA5mPG68OiKV+t9KecF2+M6r8TNTCBg4+8suqJoY
	MSvv0gDXvTDQ6tfvn8T9FeueSB2Qun+vkgw==
X-Received: from pjbse16.prod.google.com ([2002:a17:90b:5190:b0:3b9:4d8a:cd78])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:49:b0:3b4:1352:6ae with SMTP id 98e67ed59e1d1-3b970170333mr2527248a91.30.1797548069593;
 Thu, 17 Dec 2026 14:54:29 -0800 (PST)
Date: Thu, 17 Dec 2026 22:54:26 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217225428.2470806-1-rathodpriyank@google.com>
Subject: [PATCH 0/2] RDMA/irdma: Skip hardware teardown when PCI function is unreachable
From: Priyank Rathod <rathodpriyank@google.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

During DPC containment or surprise removal, irdma's auxiliary remove and
teardown paths still issue BAR0 register accesses and adminq/virtchnl
commands to an unreachable PCI function, resulting in Unsupported Request
completions that firmware-first x86_64 platforms escalate to a machine
check and arm64 root complexes can report as SError.

- Patch 1 converts rf->reset and sc_dev.vchnl_up from 1-bit bitfields to
  plain bools so lockless updates cannot race with neighbouring flags.
- Patch 2 probes PCI presence at coarse teardown, error, and timeout
  boundaries, latches unreachability with release/acquire ordering, skips
  hardware teardown and doorbell/MMIO writes once unreachable (while
  keeping normal queue teardown for AER-only frozen-but-present recovery
  and online function resets), and replaces the atomic AH create callback
  with a refcounted completion path to avoid UAF on early abort/timeout.

Reproduction steps:
1. Bind the parent NIC driver (ice or idpf) and irdma to a device below a
   DPC-capable Root Port or Downstream Port.
2. Trigger DPC containment on the upstream port (e.g. via DPC Software
   Trigger in ECAP_DPC+0x6, surprise link-down, or error injection):
   - On ice, .error_detected() unplugs the auxiliary device before link
     reset, running icrdma_remove() while the function is unreachable.
   - After a failed recovery (or surprise removal), triggering sysfs
     removal (`echo 1 > /sys/bus/pci/devices/<pf_bdf>/remove`) runs
     irdma teardown (irdma_destroy_cqp(), IRQ/AEQ/CEQ/HMC teardown)
     against an unreachable BAR0.
3. Before this series, BAR0 reads/writes complete with Unsupported
   Request, triggering a machine check on firmware-first x86_64 hosts or
   SError on arm64.  After this series, unreachability is latched, BAR0
   and adminq/virtchnl teardown accesses are skipped, and software/DMA
   resources are freed cleanly.

Testing:
- I reproduced the BAR0 UR teardown crash on real Gen3 RDMA NIC hardware
  during DPC containment and post-failure sysfs removal, and validated an
  earlier version of the teardown guard across x86_64 and arm64 servers.
- I build-tested these exact commits with W=1 C=2 across default,
  CONFIG_PCIE_DPC=n, and CONFIG_PCIEAER=n configs (0 new warnings) and
  runtime-verified them with an out-of-tree KUnit suite on x86_64 QEMU
  (CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y, CONFIG_PROVE_RAW_LOCK_NESTING=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y): 8/8 passed with 0 KASAN, lockdep, or
  kernel warnings.

Priyank Rathod (2):
  RDMA/irdma: Make reset and vchnl_up flags plain bools
  RDMA/irdma: Skip hardware teardown when the PCI function is
    unreachable

 drivers/infiniband/hw/irdma/cm.c         |   5 +-
 drivers/infiniband/hw/irdma/ctrl.c       |   8 +-
 drivers/infiniband/hw/irdma/hmc.c        |   5 +
 drivers/infiniband/hw/irdma/hw.c         | 102 ++++++++++++++-----
 drivers/infiniband/hw/irdma/i40iw_if.c   |   3 +-
 drivers/infiniband/hw/irdma/icrdma_if.c  |  24 ++++-
 drivers/infiniband/hw/irdma/ig3rdma_if.c |  15 ++-
 drivers/infiniband/hw/irdma/main.c       |   2 +
 drivers/infiniband/hw/irdma/main.h       |  91 ++++++++++++++++-
 drivers/infiniband/hw/irdma/puda.c       |   3 +
 drivers/infiniband/hw/irdma/type.h       |   2 +-
 drivers/infiniband/hw/irdma/utils.c      |  55 ++++++----
 drivers/infiniband/hw/irdma/verbs.c      | 123 +++++++++++++++++++----
 drivers/infiniband/hw/irdma/virtchnl.c   |  20 ++--
 14 files changed, 363 insertions(+), 95 deletions(-)

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
