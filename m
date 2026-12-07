Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644333;
	b=5Ag8+eCq9B0iUX9sNZbVHpv/L4Zsk0Yc9nM5Rgm6OHr4g472XN36Qzi+G7v7ghuCKfH1
	 gkL4wnQDJdqRFB0CL7FbQk/LHHsarKpKPpbhbUQfStlg87RndtuJNe4scz7LcDMw+6lFf
	 O9T35zLIMcdXo0qhuUUmqd/a/n/kUPwvVXnaw7tjHXXeRFQLJ94DxMQJlE/3UGdtFysRS
	 AyJ+pW7g7hBUtayB3BdDrosdxpggpvYdVUJ0bMi5VwnjSIlZLQC0tCegzDNhSjMrTFw8A
	 +PsQE3BXDjGTCOcH6EQjJbR6+YiRiAIfrItzGGqLPtwmPkng0BTsXcU864MKWgFPQig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644333;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6Gwll7+ECIluHBX0xRixtNjOZBtHbMSodLCc/AxSlR4=;
	b=s4bHjpF1gnw2Ltyonwct1H7INzXl6EaMln9w6o7Kana5VMI7kbzR+OR7ujX966Jtvb0u
	 zEkMq6NvAdbmYExYTqVzFS0jsNwEHB1gf2lI3zHFvd+pu9YFrXPU9f2QMrJMYpklbT5c6
	 dEwTSOmeqGYlWH6D7N6QUC/WvtQVW/nKqSH0mL6M/aiHEZJhD9rAsKRzi+3lHmX8Vg0TY
	 vhWDKQwBbFGD3QeAET4jsGqqpL45cyN+853euuebC+KxW63jDolajJN7p3p56ud+AjXWH
	 w2JjrsgAXrigNw/BRDtKd3zUIE8n0TeBXOLsms5aNCYX/tFqWx7jZYNDrzWQfRXefEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HsDQL/n9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12099606A31D;
	Mon,  7 Dec 2026 11:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsDQL/n9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25A3E1F0093B;
	Mon,  7 Dec 2026 11:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644332;
	bh=6Gwll7+ECIluHBX0xRixtNjOZBtHbMSodLCc/AxSlR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HsDQL/n90NFsaqtQPR/Be89YF292Z4P5j2NggQeE7lx5oKvGaIdamC3p9NUS70wXu
	 Yku2lIIQs6Uozkm2wrNKI4YFa2xmlK9Sj9Gk0niJhOIcTzzSc6GPdL+dhCfldkJbgl
	 g1EcIyCgosVzRKwu9hUvm2OpHG0076qxYyxPKFOrdaxJsaFLPJec7YjekZYWffzWmw
	 XRJsC907jFdyG/p+Xe9VPaA81M3D/HCdHA1B4PUcgnI8sfr/7yHmrcQY0iTm2dKcOu
	 fTk82UpH4z9PXkx81lQoCynZVHqIgBjG1KA9FcQGXV4KDtnBka+rClQsZrcMiHElHB
	 JjNkrwyJrlEsQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Eddie Wai <eddie.wai@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Chandramohan Akula <chandramohan.akula@broadcom.com>,
	linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/10] RDMA/bnxt_re: Clear en_info->rdev on bnxt_re_dev_init() failure
Date: Mon,  7 Dec 2026 11:51:00 +0000
Message-ID: <20261207115153.2995616-3-lee@kernel.org>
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

bnxt_re_add_device() stores rdev in en_info->rdev before calling
bnxt_re_dev_init().  If bnxt_re_dev_init() fails, the error path jumps
straight to ib_dealloc_device(), leaving a dangling rdev pointer in
en_info->rdev that can be dereferenced by notifier or removal callbacks.

Clear en_info->rdev via bnxt_re_update_en_info_rdev(NULL, en_info, adev)
when bnxt_re_dev_init() fails.

Fixes: dee3da3422d5 ("RDMA/bnxt_re: Change aux driver data to en_info to hold more information")
Closes: https://sashiko.dev/#/bug/linux-2289991a-d0c0-404b-b4c9-bfe1004313ad
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/infiniband/hw/bnxt_re/main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/bnxt_re/main.c b/drivers/infiniband/hw/bnxt_re/main.c
index fa0e1323a326..d4d6cc597a5b 100644
--- a/drivers/infiniband/hw/bnxt_re/main.c
+++ b/drivers/infiniband/hw/bnxt_re/main.c
@@ -2450,7 +2450,7 @@ static int bnxt_re_add_device(struct auxiliary_device *adev, u8 op_type)
 
 	rc = bnxt_re_dev_init(rdev, op_type);
 	if (rc)
-		goto re_dev_dealloc;
+		goto re_dev_clear;
 
 	rc = bnxt_re_ib_init(rdev);
 	if (rc) {
@@ -2466,6 +2466,9 @@ static int bnxt_re_add_device(struct auxiliary_device *adev, u8 op_type)
 re_dev_uninit:
 	bnxt_re_update_en_info_rdev(NULL, en_info, adev);
 	bnxt_re_dev_uninit(rdev, BNXT_RE_COMPLETE_REMOVE);
+	goto re_dev_dealloc;
+re_dev_clear:
+	bnxt_re_update_en_info_rdev(NULL, en_info, adev);
 re_dev_dealloc:
 	ib_dealloc_device(&rdev->ibdev);
 exit:
-- 
2.56.1.915.g69d5ec7298-goog

