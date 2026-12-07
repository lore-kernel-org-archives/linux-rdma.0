Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644345;
	b=Zds29YsxVy+lkjsU1EYVcw9SdMtqxTh/legOT8GcEXF/Dh4BlXXvASKwwjgcpVOOrIkn
	 FSbi299+t3zuXpod/zFzxmTCWgJnDR0Dk7NdtbkA2I2BaSWSMVxIV65GOdMXkxT2xaoiB
	 qdZffFrZHZaa9s4y8HEv8f9gsHfIdByDjHoLzrPCXZWbNJUX4CRw71PDZR0WO764yZIsl
	 lC7CfyK6JfWztZOoHbO1+APj2uCSbd1PzMt0iv7RFDWqRtG6aU9FozxVcLXwjiVQ/XJ3h
	 8x22Se8SB+yE0ziHqtcbU0AmB+doV1gHM2Gk3Ou8ProbrFcGl74Uola2GhPvD8sylyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l6Gd22dTM/sMVYQUygtC982ieQbt3ALWMVBzxM1dVNo=;
	b=o8Sv2WK71kZEO0MjfPS3FD6XTM3nNTzq4nYUCG9jGwxvv3+V74DeoqhbYoHILEMRgD4G
	 nLVOduRY2jisaPTtDwhI4m6194KN3Ctg3QQW7yJTI9zZB+FAiYLymc1/pZt/+J+SNBU6a
	 XYS8O+qQdZjushaQ18iZAzdejR4cb1MLcYdn9EHGLIy3dRzu2ovSBxHwmgtU3sNejufN5
	 jIdjyozlwt5usFch4jgQ9oOLeuCZ9Zl7UyLWKsqTrIb+yIVJ68O2r4c+n5N9yTOTi3cgc
	 oVrprR2umLVqev4nABTDpKmlPBzH1FYb93AHNM5yhDixk3Y575hsA5isxr2LtKTLh5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRTBqvEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA76606A321;
	Mon,  7 Dec 2026 11:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRTBqvEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97A81F00A11;
	Mon,  7 Dec 2026 11:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644345;
	bh=l6Gd22dTM/sMVYQUygtC982ieQbt3ALWMVBzxM1dVNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aRTBqvEMF/qqeszgtV3pTtvOIpnDB6WasYmF6CySSSr6/xybPQAM9FlumT8QCL9AG
	 1elrvfeBM+d8KKEwgmtev1TW7UWfUJQLAQLvRniC9LlSrPCNm+Rlyzxb1wK3cWV4eH
	 n2saO007mYZtqnonbvwaCiCehv7Ol0AuLqZaWDL6lUnTwiB3+etL2BYZ9G5JJ/nYn0
	 l6LWLOtFfQjJhQoD/fH0QLI1HpTPRUILtxqxcIAk0bTFYt2DokfqX6DuvVs1u+mhiD
	 eA3VxDawtRKBsPXLwEOuQw1+1YcUyvelOwZOSMMXuJHp9d0wP0QenCm4yN0S1EqerY
	 3t2/5oD+RxdkA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Cheng Xu <chengyou@linux.alibaba.com>,
	Kai Shen <kaishen@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Bernard Metzler <bernard.metzler@linux.dev>,
	Yang Li <yang.lee@linux.alibaba.com>,
	Wei Yongjun <weiyongjun1@huawei.com>,
	linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] RDMA/erdma: Check ib_umem_find_best_pgsz() return value in erdma_mem_init()
Date: Mon,  7 Dec 2026 11:51:02 +0000
Message-ID: <20261207115153.2995616-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207115153.2995616-1-lee@kernel.org>
References: <20261207115153.2995616-1-lee@kernel.org>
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

erdma_mem_init() passes the result of ib_umem_find_best_pgsz() directly
to ib_umem_num_dma_blocks() without checking for zero.  When userspace
supplies an unaligned virtual address or an overflowing range,
ib_umem_find_best_pgsz() returns 0 and triggers a divide-by-zero panic.

Return -EINVAL via err_free_mem when ib_umem_find_best_pgsz() returns 0.

Fixes: 155055771704 ("RDMA/erdma: Add verbs implementation")
Closes: https://sashiko.dev/#/bug/linux-4672ab35-0ab6-4ab4-9963-e4a1520e8c74
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/infiniband/hw/erdma/erdma_verbs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/infiniband/hw/erdma/erdma_verbs.c b/drivers/infiniband/hw/erdma/erdma_verbs.c
index ed33e83051e0..230a5dd87937 100644
--- a/drivers/infiniband/hw/erdma/erdma_verbs.c
+++ b/drivers/infiniband/hw/erdma/erdma_verbs.c
@@ -803,6 +803,10 @@ static int erdma_mem_init(struct erdma_dev *dev, struct erdma_mem *mem,
 
 		mem->page_size = ib_umem_find_best_pgsz(
 			mem->umem, attr->req_page_size, attr->virt);
+		if (!mem->page_size) {
+			ret = -EINVAL;
+			goto err_free_mem;
+		}
 		mem->mtt_nents =
 			ib_umem_num_dma_blocks(mem->umem, mem->page_size);
 		break;
-- 
2.56.1.915.g69d5ec7298-goog

