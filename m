Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644378;
	b=npp0TdDokzrBPO6BkaRmoS7Vp6zd5di0wdzFNMquNSUuZGglssa5xZlfswRoS/2sRwOv
	 zaBGtfUiTjyuVxb5AHsC3YhfBjcuuztwEPqKk18s0jWGawER4kqWMutqW+XOg/nMnqA/N
	 KIrnVc/QV4bU5bBSKhz/zuVY8OSZVZzaeTQlWoN3BT20u+zc17P53ccnT2zs1r/j8dZVp
	 vKDhKeyXji4hZSCY2p3fsCOPi5noWusFcBVkUbstZzPAchVeZSBuAgHt6TOx4DtEBGPZ7
	 NLMVPwOadAOm9Eg0gRlcTBhRf5Zq5SLLJsLOC+fDZV0DuBld9/jPv/aD7OElcik6u/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644378;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zctYJaGbD27SKhNsmZG7QHzzAIdK8Ou7kscsUawA0CA=;
	b=w/wpbd9L+/ZzBUZL2T7TVIZMPi+AadGmTQt1ygkw9Q6egMrwubDzvFMe8nduQP5wcE1R
	 BcGRIoSu8r3JrJpJ/mde4hJ993Ag20lefuIA2fnCko1rZRhaG8UZEqLL0shrE0u53xhxT
	 rHVuEvqPMv50WKtVDBXEm7TQPbFjrMn3i3v8Nqxr1E8atMAX4HccI5cIcNwWmxTMXsYez
	 TQ0358NC3fZUXDEXPp61ahR5ho2ZeJNdTBRkQ7KpfncDWEwQrjg6CJ3PLJJgWHUE/3/1Z
	 pGXoI+jQmoOQmZvjgT5WL0IpGxZcF/MFYch6L6pS5UZn6HikVpIV3lGORl1ldB46Iig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FoAc2/wb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F351B606A32F;
	Mon,  7 Dec 2026 11:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoAc2/wb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29C11F00A13;
	Mon,  7 Dec 2026 11:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644377;
	bh=zctYJaGbD27SKhNsmZG7QHzzAIdK8Ou7kscsUawA0CA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FoAc2/wb/jIUkN6Bd5HfPtAoFz5Rw45jeaLb2tW9Gt5Xtif6hgxjJ+ox7TMrTBn/2
	 S5IeImBl4hP0+C3g4iPlQc3AsLc6CufR+t8TzkhD6x5tW5M7vv5M+oZiYfLAa9yUxo
	 EypZZXwa/4cZ89mmi0PPsDJBIkD4ZZ8WwjJ/A7T9R9TWSLwkEb1NhJ8aeUrQPwbiDr
	 ugC1Ms2nE2fMzIFoXmD53anvkwBaxBEVHii42OoGabZulTUOn0+KzBWnD4BTs8pSQ+
	 quJ6rh2Z1bgSPdycW8Y+EUkKX6RtTL6vEARIIOTOj++6c9+pjqWKL7n5K8ukBc45g1
	 DO8kp0bMgo30A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Shiraz Saleem <shiraz.saleem@intel.com>,
	Sindhu Devale <sindhu.devale@intel.com>,
	linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] RDMA/irdma: Clear pbl_allocated after freeing PBLE on registration error
Date: Mon,  7 Dec 2026 11:51:07 +0000
Message-ID: <20261207115153.2995616-10-lee@kernel.org>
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

When irdma_reg_user_mr_type_mem() fails in irdma_hwreg_mr() during
memory region re-registration, the error path frees the newly allocated
PBLEs without clearing iwpbl->pbl_allocated.  Because the existing MR
remains alive on re-registration failure, subsequent deregistration or
re-registration frees the same PBLEs a second time.

Reset iwpbl->pbl_allocated to false after freeing the PBLEs.

Fixes: 5ac388db27c4 ("RDMA/irdma: Add support to re-register a memory region")
Closes: https://sashiko.dev/#/bug/linux-45c9c298-b6b6-4d24-ab21-0b8045feb2b1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/infiniband/hw/irdma/verbs.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 3eb0d4c77c87..09acd9e5134a 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -3779,8 +3779,10 @@ static int irdma_reg_user_mr_type_mem(struct irdma_mr *iwmr, int access,
 		irdma_free_stag(iwdev, stag);
 
 free_pble:
-	if (iwpbl->pble_alloc.level != PBLE_LEVEL_0 && iwpbl->pbl_allocated)
+	if (iwpbl->pble_alloc.level != PBLE_LEVEL_0 && iwpbl->pbl_allocated) {
 		irdma_free_pble(iwdev->rf->pble_rsrc, &iwpbl->pble_alloc);
+		iwpbl->pbl_allocated = false;
+	}
 
 	return err;
 }
-- 
2.56.1.915.g69d5ec7298-goog

