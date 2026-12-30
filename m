Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653999;
	b=1G8k3FIYSZ3gszra6wOtj8luVmT7OM223PqJ9LLpnf9XjU8W1bQdxglx+UqlnjNcf9r6
	 VU4wxqYitQ7pwmveegdv1yxbBB9noqG8oukLijcI5F1TqZ7OSB11B4dYdQ6HI43gdJ5Wm
	 VwViZ/vCADWvq+Qkb6Q7BvdIAZnqYIF/H50BQ294i65wKkcSYR5i44gX3Py/hNG35MW9t
	 P1GYdo9B6JEKZiit6FRiBoX2SrVV7RA34FYHpqaefoAfyA2liCrwigm+d/zSk3moELD09
	 po1+yRD5Z/9R30ErJ2f8jakWqiBm44ekmux+hJj+NYnahpaq2HMmQx9iT2zdi3skeMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Qykcmwj1h/bGMpliMCpVSwLd5i0TqoAw4S2wR4RQ4gg=;
	b=uUmjrFoC2oM+eaHepVYyIVaKsh2WgOAsZ5Pcl6nMXjBWHhlS1PYM/qOGK4A6YTkk9Obv
	 j/MaZHS3SUUzGa4pt9+/yMK+Q8RaICRIJH9xTpATGPkzl00OcYIfk70NeQ1cjCgiKp/X4
	 AacYIXZ1aw/71gNm4sT7atRv3EG2gK1tAIfYGhAmU+nz6OnYv+JSLwUZeHqna9TQaLPy/
	 BUvwXxvtVbDlM5uJdQgIj7Un1hJmXK32FU9CAognFqw+l3KrYDaAcDzxwe9RlzYfqemQ4
	 dDoaFqTh/26u4DH/xLl/bn41UCUgkOOELmX/+USIXmusEqg064CckHVjlXw2gMKvVtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fn1dN4ZP;
	arc=none smtp.remote-ip=209.85.128.198
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B86F606A684
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 18:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B86F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fn1dN4ZP
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b97e577ec9so30181637b3.1
        for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 10:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798653998; x=1799258798; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qykcmwj1h/bGMpliMCpVSwLd5i0TqoAw4S2wR4RQ4gg=;
        b=fn1dN4ZPxcEGT0Al0MWhaw3IocKe96unL6W3qPOeJnZFF607GF6MjdvMt+6YTVoCjA
         28G4etfPxTFG8q/Q5UQD6CL+Ae467ioUxR8AKx/Fo3ap0yuhuwfnIzanjQmjFrAG5/RM
         Z+ianxD2a+Dp5ox4C8HMK/OWX+AOAPNBzFsysLh66JzJmk89jg7R1Fnqxu6i4lMEQn26
         QGSU5wgjEwjzW9Z7veyD2DUo7O4LdnGNFLVMIWMPwjDlt2FBnLFTxO9+93xt6l0UQL2E
         GyYpWnnfCMHSczyjiX7m3SPKAPY6pbUTv/drEyynGMEAGjw1SI7YZ7mR5iZlyyxaGlRw
         Ns+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653998; x=1799258798;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qykcmwj1h/bGMpliMCpVSwLd5i0TqoAw4S2wR4RQ4gg=;
        b=aAcIJ8KH+KRHee2kPhV56yvmPZvG5CsIzCCLRg80YQ5vcyKeYWAAKKzdttKsFxs19X
         rp8T4shGufThRnz+qGNPT5wqRfxU3DT63nD5HXKLRGkLOrP9dSCvnleuspleSLVUyXuF
         fw6pu8o1fMpvjayt8YoZEOhuYtj0XPR2Gp+4pvi29c9FjmPlT9cGyXh1hBu3WPGsUBfg
         +eWjqVBvhtgzeZfcoRSwmduQ8oFKvwIXYioMUkwk2nloudT1cD47ISihYUoAKES4f0eK
         xpdNYT2bNuSeYpNdgmQ2HBrhYN34B4Lu4OXnENsf6WRdQtw0zE9T/6DAuY+w8ugXMFeJ
         454Q==
X-Forwarded-Encrypted: i=1; AL+hErGYPrp2qBK3fiTRXQC91tZJTty4zoMZ/prSbj/AUR+DDYbowYZncVNSmc5MB9FRikM7XkBGDoR7IbPL@vger.kernel.org
X-Gm-Message-State: AB4q+uGSvxckn5tZW7y4FSY65NgxAO2/CwJw3cIuETmuTujHjr8kwfhz
	whARbFYI/N1A5YUN9pDJisp++Gnvv+qMWWFrpH/JYYwr51D/4NJux5Gg5p2/MbbVBEtc5y+OHeE
	qAUz6kUv4Cw==
X-Received: from yxah9-n2.prod.google.com ([2002:a53:d049:0:20b0:681:dd38:9b6d])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:690e:130c:b0:682:6c6:2129
 with SMTP id 956f58d0204a3-6820eba3addmr7662321d50.109.1798653998427; Wed, 30
 Dec 2026 10:06:38 -0800 (PST)
Date: Wed, 30 Dec 2026 18:06:19 +0000
In-Reply-To: <20261230180619.3046891-1-jmoroni@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230180619.3046891-1-jmoroni@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230180619.3046891-4-jmoroni@google.com>
Subject: [PATCH iwl-net 3/3] idpf: Set DMA max segment size and segment boundary
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, 
	aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
	jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com, 
	david.m.ertman@intel.com, brianvv@google.com, decot@google.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

The PCI core sets a default 64K max DMA segment size and 4G segment
boundary for every device. irdma shares this PCI device with idpf and
maps user memory SG lists against it. Currently, irdma sets the max
segment size to UINT_MAX when it registers each IB device, while idpf
(or other RDMA vports) may already be doing DMA, and leaves the segment
boundary at the 4G default even though it does not require it.

The issue is that behind a translating IOMMU, iommu_dma_map_sg() pads
segments so that none of them crosses a 4G aligned address. With
segments of almost 4G, the padded length may not fit in the 32 bit SG
length, in which case the mapping fails with -EINVAL.

As a result, RDMA MR registration can fail if the memory has large
physically contiguous ranges, such as adjacent 1G hugetlb pages. When
the padding does fit, it leaves a gap in the IOVA range, so
ib_umem_is_contiguous() returns false and the MR uses PBLEs when it
would otherwise not need any.

Fix this by setting the max segment size to UINT_MAX and the segment
boundary mask to ULONG_MAX in idpf_dev_init() right after
libie_pci_init_dev(), before any DMA can start. This avoids changing
dma_parms while idpf is already active, and allows the existing
dma_set_max_seg_size() call to be removed from irdma once all of the
parent LAN drivers set it.

idpf does not map SG lists, so the segment boundary mask only applies
to it when a buffer is bounced through swiotlb or with some arch
specific IOMMUs.

This was discovered on an arm64 system with SMMUv3 and an idpf device,
where 32 GiB RDMA MR registration failed with -EINVAL on a 6.18-based
kernel. Tested by backporting this change to that 6.18-based kernel
(setting both in idpf_probe() before pci_set_master()) and verifying on
the same hardware that the 32 GiB RDMA workload and multi-flow TCP
traffic over strict translating SMMUv3 domains complete without DMA or
IOMMU errors. Also compile tested (W=1) on iwl-net. AI was used to
assist with auditing the LAN DMA paths, drafting this commit message,
and running the backport verification.

Fixes: f4312e6bfa2a ("idpf: implement core RDMA auxiliary dev create, init, and destroy")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index 21be83dc82b1..fbb8bc8b70f3 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -65,6 +65,9 @@ static int idpf_dev_init(struct idpf_adapter *adapter,
 	if (ret)
 		return ret;
 
+	dma_set_max_seg_size(&adapter->pdev->dev, UINT_MAX);
+	dma_set_seg_boundary(&adapter->pdev->dev, ULONG_MAX);
+
 	mmio_info->pdev = adapter->pdev;
 	INIT_LIST_HEAD(&mmio_info->mmio_list);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

