Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653995;
	b=f0E5L1a9IQtdK+01Mg1YWok3qNQOTIm/emCQxeYuxF+Waq49w6gYLvpd3aWZ2buo3SPC
	 TchZSkBFLLMmUqS4EXg5gjMZhAvC729ht1zmMqL9HosV5GtA09n1oP4bopqPUCWaCNTpF
	 G+wnOpHXFhVQquJKFcCwUgCzph7jM7CZZ4rzNWhtxsPpFmbXpf/AAtYWaYTFzuKBiyxFf
	 VwPs/Wu164G69O0Ol0GHg1ooUOyZY7OqEzXuwlH6hQYMl7g4kOt4yQojTulnH+++0yKMn
	 3ZlCC5mHOZ/rPyI5RJvhH/MEcOkJ3yAS+Do2RzgNtwGOKeLplmnhwCULkIqpVtvL73g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KkknIdGUSUk12n4cmU3ueR3zyQvBC1YEMtDH4Et8hL8=;
	b=pSe5zlaPFTbaKIp7v68MeEPS2H48C7XrvLBhDeb6mtwVmQngKmxeaDcngEjAqMEyz9+8
	 Nwn1M7vXaUEORWVynxJuRwsn1QGhP8GqbB8sL9F5aRZK2BG38AlrPfcNMbEY8ApSZVVA+
	 +kmx0UmYqsaSZtgIHZlc7vxUArgCRfb4xVQuSrx4Xw52BeqvTBXolLO3839rrAjlUEFmB
	 +aw2ZP0msVqisA8aRHAx6eN7uDTnrZVk/D1jwkXnQkOHp+qPIVOvLoAFXw4CVif/HDH70
	 pO+86SeWcoY7hSq7lKP2Um6IZsJ2amtj+HBhT1Sv9vJRMait6hcBfdliQO0fFFipqUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NztsyTfe;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC45606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 18:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC45606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NztsyTfe
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f803d850aso23359391cf.2
        for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 10:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798653994; x=1799258794; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KkknIdGUSUk12n4cmU3ueR3zyQvBC1YEMtDH4Et8hL8=;
        b=NztsyTfeJVcYdhRjINjSU6ueGEdNSGPZBFR5A2kBQLIwIYJS5osh5BaWUNVxIEQ9AW
         OzN2PJGmkhef2scTr/zv6D/8R+4N326yOUl2G6jVP9ojLFfOvsqYIskd0nOVi+Tb17dX
         GNOhimfEk6mjjG2McGCEeeF3RCcvXlGlEOMEGL/Ss004OK5jrylv0Qj/cVPiKIAFJyd4
         zetcppa5YgN6L+wvLwqDv0eH7OdHTVt7b1hYmgoFGBl6Yp0bkWNuID1Xgnb/lswWCq5/
         kto24o8bnprbNvTi/NNUTdU+WKwOmg5LNIYM7V9yJKfybdj8c2+UqHscLtVrH+5MP425
         3mIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653994; x=1799258794;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KkknIdGUSUk12n4cmU3ueR3zyQvBC1YEMtDH4Et8hL8=;
        b=ucwJmNIzS5h2bocQMAj8oTqjsBIj880PV6ymsxF9dShyl5XDJbgfWPgcTm4uP6UDZL
         zScBH090dwxTvso4rH3D7MCnqALWjOPDyrK3zdAKIb3763YaKlyLXqimWS/wbtHfXEEe
         9gqRt21+HwKM20/W9ZNPoe2HX3m4+L1tjU8Yf6BC9pgNfGNLNmyzATR/nog/Ua3e76pp
         GfO29her49v4gu/1nh3eO1Bml5Jb6cBRlBI+XNqQpzeXz1R/6hMJXktU5O9kNSxScMe6
         zbbKrBPV5il3qxR71CruP6jdhe2WhRDFtU+/wdCwN+iSQzVfG2ZuJ7f+bcAvu0kxGJhR
         7T4g==
X-Forwarded-Encrypted: i=1; AL+hErGzbhtu51f1MaEGvHxyjdbttg7QuzaTPcWgHRNe8Esg8fWYuulayZGNxR9bHLRXg6byDgrCWSpTqTbO@vger.kernel.org
X-Gm-Message-State: AB4q+uFq/7Ra6+wXa0tRqQc7Yaim2XqQyhO80iX3KRHhfQyIhz61xB/n
	MYLwQPIhVRGenwM9DAhMIycmqgCPQIPFQYFiH8fUC8rnFuKpTNbF6NGhTR7oiBljG0NHoQnfbGU
	sHPJMfka9eA==
X-Received: from qvbt11-n2.prod.google.com ([2002:a05:6214:854b:20b0:921:117d:e10e])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5f0d:0:b0:560:940b:7380
 with SMTP id d75a77b69052e-560940b7c40mr456421271cf.46.1798653994076; Wed, 30
 Dec 2026 10:06:34 -0800 (PST)
Date: Wed, 30 Dec 2026 18:06:18 +0000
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
Message-ID: <20261230180619.3046891-3-jmoroni@google.com>
Subject: [PATCH iwl-net 2/3] i40e: Set DMA max segment size and segment boundary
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
boundary for every device. irdma shares this PCI device with i40e and
maps user memory SG lists against it. Currently, irdma sets the max
segment size to UINT_MAX when it registers the IB device, while i40e
may already be doing DMA, and leaves the segment boundary at the 4G
default even though it does not require it.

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
boundary mask to ULONG_MAX in i40e_probe(), before any DMA can start.
This avoids changing dma_parms while i40e is already active, and allows
the existing dma_set_max_seg_size() call to be removed from irdma once
all of the parent LAN drivers set it.

i40e does not map SG lists, so the segment boundary mask only applies
to it when a buffer is bounced through swiotlb or with some arch
specific IOMMUs.

This was identified by inspecting the other irdma parent drivers after
encountering the -EINVAL MR registration failure on idpf. Compile
tested only (W=1); not runtime tested on i40e hardware. AI was used
to assist with auditing the LAN DMA paths and drafting this commit
message.

Fixes: f4370a85d62e ("i40e: Register auxiliary devices to provide RDMA")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index ccf0df80165f..68988e1b9808 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -15619,6 +15619,9 @@ static int i40e_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		goto err_dma;
 	}
 
+	dma_set_max_seg_size(&pdev->dev, UINT_MAX);
+	dma_set_seg_boundary(&pdev->dev, ULONG_MAX);
+
 	/* set up pci connections */
 	err = pci_request_mem_regions(pdev, i40e_driver_name);
 	if (err) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

