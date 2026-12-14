Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291730;
	b=gBtm+dwNMiSvD6O3UkZ0EFJocZhteVMuxO005FlLvI8PL6yLfNSpA7CdJrnEA+SMYHXA
	 SrbkiZM7rooyK6Rszc1RG4ODP4f/mRWNe/HK0v+/BGNP4rWldoiB2MI7QtsO+4z5radGm
	 t2n4UschUAss3aM/Gay9fn7FQWAxQPqLjnrATud9lewLoKR9HqzGB0pVNJBIMCmM11I8y
	 IV9aYUqZwEnM2QFWbIBHZFFR3m4y3Tp5UFf7dxehdJnSrvDDE+WGPiP4FI9j5o04fjS3f
	 U970c5123AJ4qDTjhUCSsKXh5sMuZm98Pg46zoG6p9E4Dmen+900gmC42HSVN3vNcJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=VXXihw8HwfctSCuAEVA79fQh5w4bD1wAnoh5PQrWGoU=;
	b=DiUQlEW98rx9bsVmf5joUQi38P4q/vNnCcSmbTA1gBKq91nYC/xByo4XuxW1LnQTCGVE
	 UPEYa2t8riRWOTcuYHSoVFn9O4yP6HDTX7J9ej8hSooBfF0fZwwn2bOFM7N9CEWgR6a8c
	 b8kam0IVXIiASt9ZG9pp2sjT4UQm59NdxEXIKHoCQou5XT7AnlwGlQu/gA1P9b7pir6I4
	 vWj1si3+UU+Rc0wrHNrtpFn1Vs40pet33eDtxMoq7EDIZWleVQPkPzSazisaPSb7wRWPx
	 ft2xV+RYKab0FKnyWrUsLVlEG/Cn8nDetEFFwh0JvkasWJ9qZG6omjVEvgLmYE3xSiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b9KrjOpE;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADEB606A31D
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 23:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b9KrjOpE
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921db6a9009so991556d6.3
        for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 15:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291728; x=1797896528; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VXXihw8HwfctSCuAEVA79fQh5w4bD1wAnoh5PQrWGoU=;
        b=b9KrjOpED8EXjBAN1Pilgc4OcJM2NX4NtlyqPT/WKQJZuWGPYM3SPt5kCTgwKc9ChV
         6Ub33OEZFkI3H0Oxc1TuNtY6NTRcJpU0LJlNY+w96ngK2C0jGDxxA+mE42S34I/o8aSH
         JNJRvsP8S6elI1q6TTecsgMYwNqGAnO/KzpKQ3dgnnKVyiqYFQvO3uBvIL6SCU1y1voB
         +ofpHHE7N1SBPXNrfPnfV22VO3j+9oqdHjPWK/SkwhnQqVXXGuO6LcTWDzYkhj3Ffe1a
         7z8iQr8URk7qCA6oLv4yQzk4LH+3L92gtZLlBIPD3NQ8oTm1g7h7hKBt19EAjgsOE+6O
         7ivg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291728; x=1797896528;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VXXihw8HwfctSCuAEVA79fQh5w4bD1wAnoh5PQrWGoU=;
        b=dDiUNka5vKniR3+SxWCKw+5G99448Am4m43dMvBqGwOPdLN77i/VETsTJJp/XRzFs4
         915qZx5PYY2AUMYCapj7//KBJ59pfWJpRw+6IxanUZfZ7MOo/J3qbvGyIhJSAMM1B2gE
         qloY01rp1TCFLyHVzLZusDnVtVa3w+vHdKN/50VRKm+pF88vGoHUfahz4pPUxmr5q40r
         uG3lShbNx8i4OIo0taCiqWiYB1bN1LcAHWdilI08iY8Dmwu0XMmSw3jvm+EkBbXiPN8g
         C27Di04LVRDZl+qjewcUwmlibAbWwCrch0ehgomunC4VgabhPuBYk1z2M8PCbcMkaEoN
         W+WQ==
X-Forwarded-Encrypted: i=1; AL+hErH7vvqOzsbmLMe7LhUp5Ji0IYLxOQYT/DZkoKSElEa5F565J9t/4K+7xaGI0QsUlq+Y/8K7fsj93Lfr@vger.kernel.org
X-Gm-Message-State: AB4q+uFMy4uQ0EBY845dtOyZhduRDf3urZ6V0BmFJPw9zrX4v4sTW4dU
	dRwF4T6cKbkSC+SutOUx7DuO0vK8OBnzE5Oag3mD3eF0F+VTmZHj/sKq6yasIbC4v1s+o/3zAV7
	dNZrcXHM79A==
X-Received: from qvww11-n2.prod.google.com ([2002:a05:6214:80cb:20b0:923:e7c7:27cf])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4a07:b0:923:e204:c27f
 with SMTP id 6a1803df08f44-92423bdbc1amr7989176d6.29.1797291727967; Mon, 14
 Dec 2026 15:42:07 -0800 (PST)
Date: Mon, 14 Dec 2026 23:42:01 +0000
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
Message-ID: <20261214234204.3449583-1-jmoroni@google.com>
Subject: [PATCH iwl-net v3 0/3] idpf, RDMA/irdma: Wait for device reset before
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

Changes in v3:
 - Call idpf_ptp_release() before triggering the reset so PTP MMIO
   accesses and the PTP aux worker do not keep running across reset or
   after a reset timeout (Sashiko).
 - Document the device_lock() trade-off for a manual unbind of irdma
   during a reset in the commit messages of patches 1 and 2, and the
   dependency on "idpf: wait for the reset completed state in
   idpf_check_reset_complete()" in patch 1.
 - Rebased onto the current dev-queue.

Changes in v2:
 - idpf sends WARN_REMOVE from idpf_remove() and idpf_shutdown(),
   and irdma stops waiting when it arrives. This removes a 30 second
   stall during idpf removal (Sashiko).
 - ig3rdma_core_remove() only cancels the wait if idpf has not
   started a reset. If irdma is unbound or unloaded during a reset,
   the removal now waits for the timeout instead of releasing memory
   while the hardware may still be running (Sashiko).
 - Rebased onto the current dev-queue.

v2: https://lore.kernel.org/r/20261212022755.747945-1-jmoroni@google.com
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
 drivers/net/ethernet/intel/idpf/idpf_lib.c  | 23 +++++--
 drivers/net/ethernet/intel/idpf/idpf_main.c |  8 +++
 include/linux/net/intel/iidc_rdma.h         |  2 +
 10 files changed, 132 insertions(+), 12 deletions(-)


base-commit: 41ffdc2844dc074a47274435a23fed9393638387
-- 
2.56.1.987.g2ec0ab4260-goog

