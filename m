Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042483;
	b=gdnzIfuysXQ0osXj7Kwp9mTAEBcNdHWCf2rv/Hywv/2TfmMKzijtP01ehQOEAl28WO8d
	 UY1H1v9CMOIXlLJZLzeI8bOrgi2pj1/JmTpl+25AKYpvR9jIU0NdVsxSMgF2xkzZbnMFU
	 by6XU3yGq15+AROIGAzDUBTUPeK4OCTHJY6OYDp+/vpDUewdXkb6Q8qVL3/znkfQRB3Cs
	 HgDRmsbGnUk9+Czhk+p6KSknQQesjXBy1dmEA8DBVMmQFiFB6XIpMDffzYX+n9OgfINb1
	 npHQoZAHBXPIR5BKoRzc1qh/1c4PcP6cc0lHrOfF0P2ar455TuEQYth0jI2J8TN2yNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=1BOpYBccPCMc5r6r+8DupUPdhpNrmMP3dWIIp4JVQ6M=;
	b=jAosgamt7faYkuNvN+XW9+QK0koZKGwwto44aj5GTAr7NgIMtFb2+Q1SSSWRbRCXyVck
	 fvwgRwHqUHn7Njz9ZrkL5wA3VLOcdlgUZUU3ExG8WOX2DQaE39owKo4Lg0pPpjDAsIgg5
	 4UtMDyg1ewaGfifeVSpHqlkmQQ1htGNcq33CMT0qPieNOi9LyyxO24DCykSDbIhdJ2MSx
	 mwQDjKCivECduOR7MaBa9sczPzZPgRHd2cDhALJ2gfOa+toXF8f7KDt3cfMQD8xMJEgZ4
	 UYUK52vbenRaTHjyY8sNOddM4fIkuBEb4InqpjdCy4kWrDm5udWhLwKv1J1dwpfqbJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tykr4MBm;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC5F606A31D
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 02:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tykr4MBm
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a75bc3ba8so277929785a.0
        for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 18:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042482; x=1797647282; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1BOpYBccPCMc5r6r+8DupUPdhpNrmMP3dWIIp4JVQ6M=;
        b=Tykr4MBmppitGC1bWCD1sgMdqnkNhEnNFd7nU8CiVqKzKvOndxyVQftgOftDxtfc56
         uph0niTN5iDynbl3rnDt1IMENP4ZI9YM9VjUIC9WOYDsXCHIa3bdCdZsC+4VThsI3b+E
         RSd3yCDT5P/7J5x/no3qXIRj779b5lf4krOrZVY1R9m7nYr+JOozFFHahA3s5mYjGb/h
         P88pSsd2AyAYCJnBoOPheQPouIZHDtUE28EGM2L2K2D10rDbcJq8BbmurEY+MUuur9ue
         jK1BzAYi3D9ub6zeAenz/UeAGZev621HmouOgHjQ8aJvBV34rHHv/frWHjNStiSDpPSA
         tX1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042482; x=1797647282;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1BOpYBccPCMc5r6r+8DupUPdhpNrmMP3dWIIp4JVQ6M=;
        b=K8JGwVHkM9Hx7xDaHtZ9b1/wEoRswyGMeD5A4u3Frm5JViNMOfgTBaX7k60Sk5+Rdt
         y/X9DB+WFpxUwiZJ/SiCv5H8uguLjEgZLZJNOO8MrIsbDwKn8IIMNutL2uzIFjwZzUIF
         cF51uu+7k8CZSRDbPknV0d4Dv8gu7adNUt1ac6GMK+fc7QDVNi93TjClC9d6yCB0wAQU
         NFGPAeOiyiNMNso2RnCthLm1HEYIgPuIgNhAmLubNiNrFFBarRigOLMKNNIt1k/HSY6Y
         H5ZYcI8jukWDhtEuk0an8HIEfYmd/hutQyyRg4GI8TDEzz5tu6NdMocuOwd2YT7c91Oe
         uDJg==
X-Forwarded-Encrypted: i=1; AL+hErFr6Pbv9UNR7DxH1juEEWBaoJPWBBrcoMZMtzcGyOC5pWHekq/Hox1G8koTZk2epSPtCH1Tnhrs2SCt@vger.kernel.org
X-Gm-Message-State: APuU4Z+4nb2gansTSiRgJ7TZc9PjoHXhWtkB4+n2heMH0YClunZQjOFo
	XqDiNYGBlDKjfGmLQGNrSH6Qv4L0CjCUIj5OdsVbhfw8kVbsZG3+IhQf5gdpI9Ivee9TPNj+eR9
	CHJxDooVDPQ==
X-Received: from qkbdc26-n1.prod.google.com ([2002:a05:620a:541a:10b0:945:c1cc:1391])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:45a7:b0:949:a139:2f2a
 with SMTP id af79cd13be357-94ae6aa7655mr666467585a.9.1797042481811; Fri, 11
 Dec 2026 18:28:01 -0800 (PST)
Date: Sat, 12 Dec 2026 02:27:52 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212022755.747945-1-jmoroni@google.com>
Subject: [PATCH iwl-net v2 0/3] idpf, RDMA/irdma: Wait for device reset before
 releasing memory
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
	joshua.a.hay@intel.com, madhu.chittim@intel.com, brianvv@google.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

When irdma requests a function reset (for example, after a CQP
timeout), idpf removes the RDMA aux devices before it triggers the
HW reset. irdma rejects all CQP commands once a reset is pending,
so the destroy calls made during device removal either fail, which
leaks pinned pages, or free memory that the hardware may still be
using.

Patch 1 changes idpf to trigger the reset and wait for it to
complete before the core is deinitialized, and adds an AFTER_RESET
event to notify irdma once the hardware has been reset. It also
adds a WARN_REMOVE event that is sent during remove/shutdown so
that irdma does not wait for an event that can never come.

Patches 2 and 3 use the events in irdma:
 - Patch 2 waits for AFTER_RESET when a destroy command fails
   because of a reset so that memory is only released after the
   hardware has stopped.
 - Patch 3 does the same when a dma-buf revoke fails.

Patches 2 and 3 depend on the events added in patch 1, so I think it
makes sense for the whole series to go through iwl-net, but please
let me know if another approach is preferred.

The wait only applies to idpf. ice and i40e do not send the events
and are unchanged by this series. They will be addressed
separately.

The series relies on "idpf: wait for the reset completed state in
idpf_check_reset_complete()", which is in dev-queue. Without it,
idpf_check_reset_complete() can return while the function still
reads as active, and AFTER_RESET would be sent before the reset has
taken effect.

These issues were hit in production when an unrelated device error
caused a CQP timeout, which then caused irdma to request a reset,
resulting in the IB device being deregistered while in use. This
resulted in the IB core warnings being triggered. After digging
into it (manually), the potential DMA-after-unpin scenario was
proven with a focused test (all on GEN3 HW).

Tested on an idpf VF (GEN3 HW) with resets requested through a
debug hook that simulates a CQP timeout, with the whole series
applied. The details are in each patch.

Changes in v2:
 - idpf sends WARN_REMOVE from idpf_remove() and idpf_shutdown(),
   and irdma stops waiting when it arrives. This removes a 30 second
   stall during idpf removal (Sashiko).
 - ig3rdma_core_remove() only cancels the wait if idpf has not
   started a reset. If irdma is unbound or unloaded during a reset,
   the removal now waits for the timeout instead of releasing memory
   while the hardware may still be running (Sashiko).
 - Rebased onto the current dev-queue.

v1: https://lore.kernel.org/r/20261209030522.1257086-1-jmoroni@google.com

Jacob Moroni (3):
  idpf: reset the device before removing the RDMA aux devices
  RDMA/irdma: Wait for reset completion before releasing memory
  RDMA/irdma: Wait for the reset when a dma-buf revoke fails

 drivers/infiniband/hw/irdma/hw.c            |  2 +
 drivers/infiniband/hw/irdma/ig3rdma_if.c    | 20 ++++++
 drivers/infiniband/hw/irdma/main.h          |  7 ++
 drivers/infiniband/hw/irdma/utils.c         | 73 ++++++++++++++++++++-
 drivers/infiniband/hw/irdma/verbs.c         |  1 +
 drivers/net/ethernet/intel/idpf/idpf.h      |  3 +-
 drivers/net/ethernet/intel/idpf/idpf_idc.c  |  5 +-
 drivers/net/ethernet/intel/idpf/idpf_lib.c  | 22 +++++--
 drivers/net/ethernet/intel/idpf/idpf_main.c |  8 +++
 include/linux/net/intel/iidc_rdma.h         |  2 +
 10 files changed, 131 insertions(+), 12 deletions(-)


base-commit: 33ec2d72c8af38fc24c550d1bb5ed05f701dfe4f
-- 
2.56.1.987.g2ec0ab4260-goog

