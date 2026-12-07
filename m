Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644371;
	b=uwu5Qu3+KNBaO4tuIGCqkzulUgLJiK+dW7rt9izth0RyyPvBoMeNRLZ6kBd2CyhsLTqS
	 oLNaAqh3U4DB4vdjt6JFK/pOmiWsVoY7gAgmKvwB6YD3N49Hn1E9bKvH/nfoZRoir4DJS
	 xs/mPzcfj6Hucale6wHKk3feVqtULyFTVrt53itxVkEk55SIJ68iLEug7jsMudGK803BF
	 GM9TCU40H+eeqmHHHAgy0bU0rebf50I8DZ1TJsPalCFjOXPOiZw6uEk35Kun12xH3lZPJ
	 LqEZYMPnoyoPeMAI4xeGKuHFCWZa5W98pzLSmEhADtkXpsXytzmim5dL/gPiZMlZkSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OIlS5gnH0b8/xqQwrnrUhnEaJ7OIOyy1VGKI0o/rtZM=;
	b=Y5J6ee/FyO0dR9SUZlQdx8fSEylJNNry+plmsh3XrKa2EgeRAkri4OJyjeB1pNOXgX1D
	 Rwr030t8AgoktrgSpfmYqVjQ60lNA/5Ye82S8CGRm0WId6We/Up9jGMDgzGu56jDnJOdv
	 zOkN249IOkqTX5Rs4KUw3eziHzU6YsV0aEB2hiA4BfQflIuAI5mGvL5Zg6Mi/0bYSvgzb
	 4pheRrxtmtRTBV1XjuphE1CESaSFs3laC48fkoZuoF5CmlYbYVnUeoVpZqaluT2X+0kV3
	 Gg8BUZfyOi2m86JheMTc7l+dE7XeIZEdmyQXZRywJb3ZhLKyVskHC/u3i5QS86k06fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZDSWFCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186EF606A31F;
	Mon,  7 Dec 2026 11:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZDSWFCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714AC1F0093B;
	Mon,  7 Dec 2026 11:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644371;
	bh=OIlS5gnH0b8/xqQwrnrUhnEaJ7OIOyy1VGKI0o/rtZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AZDSWFCdvIwfPyHCqzy/R+/zxSw4OMkFOaH8lThO0/wOUfRUtRbKWCtnTJeC7p9Cp
	 tHn4PAcApLU8YsKfMDw4nwubzlUlW9oyozzJJtuzNTCVptPSlYnqGBemY3oxE7LS8j
	 tws7uYRePxZ6F4fEJcvO5R/RB8/slWr+u/REpQhZ8migw2vtZuBw6GUrpO96t81wNH
	 2tkaLe7mcE3++5cawVkxDURQF3oQb7qKn3Fmjzm3/qnP2aO3iwVPRCogP/kPx6V5wh
	 qFo3o+l+bxcass4Acz1QYFgHthFjMEI1IQFjyzVKYvWwcyklbiwnarUHtmrAxQCjD3
	 fT6IHb1NhFICA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Michal Kalderon <mkalderon@marvell.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Doug Ledford <dledford@redhat.com>,
	"Amrani, Ram" <Ram.Amrani@cavium.com>,
	linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] RDMA/qedr: Preserve error code in qedr_create_user_qp()
Date: Mon,  7 Dec 2026 11:51:06 +0000
Message-ID: <20261207115153.2995616-9-lee@kernel.org>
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

When qedr_create_user_qp() fails after creating the hardware QP, the err
label overwrites rc with the return value of rdma_destroy_qp().  When
teardown succeeds, rc becomes 0 and qedr_create_user_qp() returns
success after cleaning up the QP, leaving a destroyed QP registered with
the IB core and causing a use-after-free.

Store the return value of rdma_destroy_qp() in a separate variable so
the original error code in rc is returned to the caller.

Fixes: df15856132bc ("RDMA/qedr: restructure functions that create/destroy QPs")
Closes: https://sashiko.dev/#/bug/linux-9b8b2192-0681-4623-9a3c-9db246d3dc73
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/infiniband/hw/qedr/verbs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/hw/qedr/verbs.c b/drivers/infiniband/hw/qedr/verbs.c
index d6077605741e..0a793cc3e611 100644
--- a/drivers/infiniband/hw/qedr/verbs.c
+++ b/drivers/infiniband/hw/qedr/verbs.c
@@ -1816,6 +1816,7 @@ static int qedr_create_user_qp(struct qedr_dev *dev,
 	int alloc_and_init = rdma_protocol_roce(&dev->ibdev, 1);
 	struct qedr_ucontext *ctx = NULL;
 	struct qedr_pd *pd = NULL;
+	int destroy_rc;
 	int rc = 0;
 
 	qp->create_type = QEDR_QP_CREATE_USER;
@@ -1947,9 +1948,9 @@ static int qedr_create_user_qp(struct qedr_dev *dev,
 	qedr_qp_user_print(dev, qp);
 	return rc;
 err:
-	rc = dev->ops->rdma_destroy_qp(dev->rdma_ctx, qp->qed_qp);
-	if (rc)
-		DP_ERR(dev, "create qp: fatal fault. rc=%d", rc);
+	destroy_rc = dev->ops->rdma_destroy_qp(dev->rdma_ctx, qp->qed_qp);
+	if (destroy_rc)
+		DP_ERR(dev, "create qp: fatal fault. rc=%d", destroy_rc);
 
 err1:
 	qedr_cleanup_user(dev, ctx, qp);
-- 
2.56.1.915.g69d5ec7298-goog

