Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785530;
	b=pqI4E0/EQ2iqgh6lBOp8ePWZMIMtVS9KcGe17Xvk+S3LL0g6RmmtP5VeYnnQsLTFFtmq
	 55K532mhCJTkvdJI/tuW6peQVMZsog51aw3fy36PLiMQ/KLz6BPF9uSQKBn2F0tpedVdy
	 73Rp5ODtVRY3djiuEq9hbEBTSIPHV/E7jldkgYAdi3yd2hEeXNXRkXa/xyn478OLYnQgV
	 fMC0Xsmgcyvj/U/9wwwIdLDOWAXecZCZpstyA791mvbZUaEKOUB7Tpj5uQrh7fozXSm/G
	 duOXwF0fmTgnBhGdyTE08oTJQ7ZAvEtu0UDQLkAQWKLkV06HBAcJ2xPTRjiqHU7iaaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ik9oF3haI1pFAywnHnOrgW3yxEIclrJFZpojQKdC8Xc=;
	b=LkN8H4dl5XSrGdWq+adC+Vd73V/DxHh3qXt1cS2lhlMQmwl/hQHNiOEPDA/YzXm7uUc+
	 xgCp+9MRS2gLZ8fyChfmmGuWW/7ztTjxoFmdOzwVE07GBz9qr0cVCqWKN0bF5xP9jJ/PG
	 J7padXrcB/jLkUNxlogtessmEbqDrm7RmPL3YrTYJzOLvApig3Ynb7KHYTnuLuxqe9qC6
	 xd1Ze/O1n+sjckqgBfBx8GrUjsqQzYhFRF0AONFrgd8N9PfBbtzLfX0hVGaJj6JUEyBxe
	 WUFaECVspU4R+SFsg5JouvoDf4lNP77ghf9GdYqNAs8AalZLe7yiyXI1pY+27EeLmZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TjnFPpNS;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044CB606A32F
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 03:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 044CB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TjnFPpNS
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9211d51dd37so7304736d6.3
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 19:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785529; x=1797390329; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ik9oF3haI1pFAywnHnOrgW3yxEIclrJFZpojQKdC8Xc=;
        b=TjnFPpNSq6aML69V11I33bhAG7S/mC2FsxTE7N8OEpKZ036shP7W4f2pY+3CmRXXLl
         pw2XLob9RivTBEEYfaI5swnjVE84FM3v+RKxluerOehEIWa+egwK5Yl1QOSWt0nJHBUn
         tESMuB/Et7+Y3t4uCUhSdx/I2VmPYUZzJYRdDJj4HtW4aVePoegpG/wbFjTXQob2tWlm
         xf8FA7+xAmEwU2HvcTZ/iCBhHBbxIGDApuuTvi6e5cOztH7SnMICoGuZOKLUq40646FJ
         AD53dmSxk8MPg4gMLHQ9BQZXsTvHTI8MP8GNY6d2zxQXDe+/0iC//CxBo6txZC/VPJmv
         FGUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785529; x=1797390329;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ik9oF3haI1pFAywnHnOrgW3yxEIclrJFZpojQKdC8Xc=;
        b=emGVi7JUQbXVQnM32vNXaNqGBGLLJFGWbdsBi9NtDRf7vfeVT0eQcfsiGSih1i/lMQ
         HhrGz28Va6fV6hGm3LoTE8CFv1FCMjcB7Lp/byYBLWqZxi54SOxHqJbN8WQhHSSzaAw+
         zaQUGsFjADPNpRjmc3Xlz0jnUg/N0WokizghgP+e56ylRivjWCfG3NmaVG5VwykISAAI
         5Kao9CMpanMPLvkTZzlcbNnSKjZ/k5XM9rs0tLkmI5XgUCwz7JsNS7Sm1CBFRmlcn2ES
         OXFQouxYSnztN4CLddApZyU/Nf9Q3oVN3C8Ja6glADjs1bNQyhhLHDkJk8KYcQjm50eW
         94aA==
X-Forwarded-Encrypted: i=1; AL+hErHK0ImdH6QHV+ELkB8AtUOZFQ9cbJIi+yKtmKnD0Ng6s7mgH55ey8aGuY2I/+i5dZsGwnTt7ax4wQS8@vger.kernel.org
X-Gm-Message-State: APuU4Z+hxBrJLzIEIA0AqTHcxRiTvYcoLyVPJ/178ndnicI47lhH+/Ww
	dfSdVtVL+rtcgpb0bcdJnbK47jNZPMRpx/AcwcGvx1e3luGQGQy1agrMNHfR4K7qsmnzrJU84Ho
	zjnnsWlsl7Q==
X-Received: from qkbay7.prod.google.com ([2002:a05:620a:1787:b0:93e:56ae:e177])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a881:10b0:93e:f931:a886
 with SMTP id af79cd13be357-94ac2e6abf1mr187571285a.57.1796785528767; Tue, 08
 Dec 2026 19:05:28 -0800 (PST)
Date: Wed,  9 Dec 2026 03:05:19 +0000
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
Message-ID: <20261209030522.1257086-1-jmoroni@google.com>
Subject: [PATCH iwl-net 0/3] idpf, RDMA/irdma: Wait for device reset before
 releasing memory
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
	joshua.a.hay@intel.com, madhu.chittim@intel.com, mustafa.ismail@intel.com, 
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
event to notify irdma once the hardware has been reset.

Patches 2 and 3 use the event in irdma:
 - Patch 2 waits for it when a destroy command fails because of a
   reset, so that memory is only released after the hardware has
   stopped.
 - Patch 3 does the same when a dma-buf revoke fails.

Patches 2 and 3 depend on the event added in patch 1, so I think it
makes sense for the whole series to go through iwl-net, but please
let me know if another approach is preferred.

The wait only applies to idpf. ice and i40e do not send the event
and are unchanged by this series. They will be addressed
separately.

Testing:
 - Tested on an idpf VF (GEN3 HW) with resets requested through a
   debug hook that simulates a CQP timeout, with the whole series
   applied. The details are in each patch.

Jacob Moroni (3):
  idpf: reset the device before removing the RDMA aux devices
  RDMA/irdma: Wait for reset completion before releasing memory
  RDMA/irdma: Wait for the reset when a dma-buf revoke fails

 drivers/infiniband/hw/irdma/hw.c           |  2 +
 drivers/infiniband/hw/irdma/ig3rdma_if.c   |  6 ++
 drivers/infiniband/hw/irdma/main.h         |  6 ++
 drivers/infiniband/hw/irdma/utils.c        | 74 +++++++++++++++++++++-
 drivers/infiniband/hw/irdma/verbs.c        |  1 +
 drivers/net/ethernet/intel/idpf/idpf.h     |  3 +-
 drivers/net/ethernet/intel/idpf/idpf_idc.c |  5 +-
 drivers/net/ethernet/intel/idpf/idpf_lib.c | 22 +++++--
 include/linux/net/intel/iidc_rdma.h        |  1 +
 9 files changed, 108 insertions(+), 12 deletions(-)


base-commit: 7ad4176ddca210b59bed4534a05e3b6aff6728ce
-- 
2.56.1.987.g2ec0ab4260-goog

