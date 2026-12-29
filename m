Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563900;
	b=v28uoRtz+XuZbl9sVao6DD/jOxGhKErReXN7xPPfOnn76N1KIQ6Ihjz9x/r/UywBUDtj
	 JZojVBccPotCQSxnXhD/VZurSXjfuo0sJQaLifv1kNlOIBkI9el8fnB84jakaY+u/8bDE
	 ilwHbgXRtSCF82A7sWRNJdLjVH6NxL4OIk6XaTlmQuwuY2pr0rj+xhHDGREy34PQ/CWGW
	 wKKc5Ijk+ln0NL4cDB7/7qid+TVdMPeAzb8S/PU1+nzirwXv14bxTpi+XrGJkBo2Cgj99
	 SskOKvIItndt9xULxX9VJPk7CAPy4jIcF+G9zckjz1Ih1QIF8kstE/seDPxqDJTzurg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=ndkWs5/Re3HiQv0aMXxWO7ppELayrhDuZL8fnlS83rw=;
	b=BcZSqEWNFMJHIvXIWCuG9HCXA4lW+kAA8iOCFKlO/C/ljT0R2oj2LELRbKIls6D03qTn
	 SF+p8iezGTFMF+9hqpXb8aJVRmh51ikqS/U0bkK8rIS9HEBeMCkL21Fbxb3zB5huwl6gx
	 MdWo6lgGreqS9LPAOVEX4Rh540BiOoxXJQnBWbIUsKraGskBj/33gHXm3KIbcI26HG6/P
	 zZz+UN2oc8ZnCdlz6AQF856wM2rx7qP8WGGAAfNQ7zH4xRMuJ8xd+nGFPqH35b3DsHKE7
	 d/W2GZP7RSTYWb5DVHZuzdAUjfKcCiiqJL/Mgvtj8sV83IM+x7jHMcD7yx8oLLiDwEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nb39s2dq;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01B0606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 17:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nb39s2dq
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9264d0bea7bso108961146d6.1
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 09:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798563898; x=1799168698; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ndkWs5/Re3HiQv0aMXxWO7ppELayrhDuZL8fnlS83rw=;
        b=nb39s2dqbc0D1YTF/DMVlLcFNPytMkWA9Jswiuu+KthfJQ4ovR1wOx8KKrJfWB4opV
         I8zP0hqEbbziajCNaDU/T7Lk9jl7aOkAK5d/TZpgnmfjQYOxqK8C8mSXf2ejak2OnZ1d
         5klJGh5UteJ1km9oMGVYt+05lV8ZcbQyksE7ZMks9z13dEB9bHJUVr9Kdn1wA8faBZI3
         BBjsIr7WEMdXsWnHKzEfvsxH53T04zlW9tPxxCpNxfLv1CCGsTr4lQm2oZcLi7juxRFU
         lpQxJ2ekee/jkwZh4pZ4pvUsyzIizhXyXfqiinBk5aThOLxtwqmol5RFb/oI0bt1AOcW
         U+Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563898; x=1799168698;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ndkWs5/Re3HiQv0aMXxWO7ppELayrhDuZL8fnlS83rw=;
        b=H+SUwt+gHuKZNFwl4tDbDkDyiZWFAhKvj1xWeCevuWbV2OUkttvZ5PXZjQ5FnJjiFE
         YSBNhCRGgAhm2q9C5RYzY+qFP2M/C8WQrWVt15nOk0ha82qW2jYaeVfrjHyAX1N/8FP1
         ygYargioY4YxUbD5DVBjNmTT6myNyOuI+9TSfYsIJ7A3mr257TOT2lQskJlEpk3WF2de
         0f9b+xHvKRWwPcl4yBsZzPSH6v9HMLYvhwch0DQOncO+uBb8ObVeaUCKWM5P2KxUDsTT
         mmWZkiNyKc9MATYvBtxxco/5fOQYtex5V8iY9fgOrFw/3FfgBjouvj7/SI6gLTSTkvPP
         j/nw==
X-Gm-Message-State: AB4q+uEyJBpR9kUo9KWIULEZTL+4RTcH0mizN2V8coRJ98dq49zfjXpY
	ohI1jmvFLI7Snu2l6xQNaPbe45v7vIVX3QN/zMhjFpmTJK2eRv0yVvKTrKUyXP9eL8H1QMU4Pkh
	AGRDRcTbVhA==
X-Received: from qvac13-n1.prod.google.com ([2002:a05:6214:820d:10b0:924:2a7a:8f32])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:848b:20b0:925:c0b3:48e5
 with SMTP id 6a1803df08f44-925c0b34e9emr278516096d6.11.1798563897753; Tue, 29
 Dec 2026 09:04:57 -0800 (PST)
Date: Tue, 29 Dec 2026 17:04:56 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229170456.303187-1-jmoroni@google.com>
Subject: [PATCH rdma-next] RDMA/irdma: Remove 4G DMA segment boundary
From: Jacob Moroni <jmoroni@google.com>
To: tatyana.e.nikolova@intel.com, jgg@ziepe.ca, leon@kernel.org
Cc: linux-rdma@vger.kernel.org, Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

The PCI core sets a default 4G DMA segment boundary for every device.
irdma sets the max segment size to UINT_MAX but leaves the boundary at
the 4G default, even though it does not require it.

The issue is that behind a translating IOMMU, iommu_dma_map_sg() pads
segments so that none of them crosses a 4G aligned address. With
segments of almost 4G, the padded length may not fit in the 32 bit SG
length, in which case the mapping fails with -EINVAL since commit
1c8f6308e557 ("iommu/dma: Catch scatterlist length overflows"). Before
that commit, the length wrapped silently.

As a result, MR registration can fail if the memory has large
physically contiguous ranges, such as adjacent 1G hugetlb pages. When
the padding does fit, it leaves a gap in the IOVA range, so
ib_umem_is_contiguous() returns false and the MR uses PBLEs when it
would otherwise not need any.

Fix this by setting the segment boundary mask to ULONG_MAX so that
the IOVA range is never padded.

Fixes: b48c24c2d710 ("RDMA/irdma: Implement device supported verb APIs")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
The mask is set on the PCI device shared with ice/idpf/i40e. They do
not map SG lists, so it only applies to them when a buffer is bounced
through swiotlb or with some arch specific IOMMUs. This could also be
set in those drivers at probe; it is done here next to the existing
max segment size setting so it only applies when RDMA is in use.

 drivers/infiniband/hw/irdma/verbs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index a306d178866c..09f90369b587 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -6067,6 +6067,7 @@ int irdma_ib_register_device(struct irdma_device *iwdev)
 	if (ret)
 		goto error;
 	dma_set_max_seg_size(iwdev->rf->hw.device, UINT_MAX);
+	dma_set_seg_boundary(iwdev->rf->hw.device, ULONG_MAX);
 	ret = ib_register_device(&iwdev->ibdev, "irdma%d", iwdev->rf->hw.device);
 	if (ret)
 		goto error;
-- 
2.98.0.rc2.307.g244b56dba8-goog

