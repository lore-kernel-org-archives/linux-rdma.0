Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644326;
	b=FagTt+jbUebnlC20V2BsMQA/LzYhnEMYUKd15rYq9kiHGI/lEbrNtrwnjSO+fFLzLmNa
	 C3LLJXldgVU6TzvzTJ1LWzWD1myQfaWbV+OEoP/R2dkyhxpqKeO4ma+VTbXAd/3//OScu
	 dFH+sM7Vrm8Yg0b2mG+g9yaKl8ex/4+Mr3DRE38UPXYK9cpHkiNlnIU8I6o5QzIZCNR+2
	 cfQdsW+k0sVQruob+J13Kovw8kZALK7NzXh1jZC0FrQ20Tf4AitL4az4D330I/FxEJU5U
	 uge+YWyEpwKwacUdFCQzvQzseE31NKYnYhdELm5fMXuJRr4UZPv1H9vA9+FgiimQYbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/bSb95UTjJCzFy5utVj/SkLLu9PVsAt+lIBE4/31fr4=;
	b=d1sbF1sobTLrocbo/0nwC1szTgXgmS+Xk3fpvLWKxrReziikzoV0J96vTP0pSw6Dsn4X
	 Ybr8X7wA40vgaK4y6NXkIIsCTyeH5jC9sTMMbqPPVP/VB8H0/z3gXdsfQuIRhdHiN0E8e
	 AX/yiOjcDNnO7zAr+jxL9K5qFtIn4l1nQwH4nnX+SFrva1foXht68v8vDBIt64fkJuw/j
	 RSrBo7sX82LBLaO8WuyPpbRgehlu53LP+ZXFF3Evc4LInmjYsqvAvZ5KNgOxGixAFXAXK
	 x6NR4oskgRhtCk3fWpvVJxJ2xMHxkS9u931Jav4FIp0Y1PBaF5v0mMPT7aj7sTSr2DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kkfgh8zS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA2B606A31D;
	Mon,  7 Dec 2026 11:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kkfgh8zS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2CD21F00A10;
	Mon,  7 Dec 2026 11:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644326;
	bh=/bSb95UTjJCzFy5utVj/SkLLu9PVsAt+lIBE4/31fr4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kkfgh8zS8lvsQbDKsK1KKC4gu6830OrYyzIhG1kloiaZXExwbnqtoEPmrbPeGnVJM
	 elg+JEJFZ7RCbrDXiMxHItxzmchcyp5Svd00ByQ9W34+toaxr5b3dJ/ie2SXTTDog9
	 WWfQN8PeqB3FN9HfiS1NPT2viiZuMmK60u+TKkCuJdd87eEUpWrLqwlDs3cynUPWkO
	 p02vjaXh7AoRNB6YArFoXw2SAYFLNTD8+33YF6RtmwerS5nMTkZ5Qh2NlpeVgAreeI
	 RlcJquacXaETe1qVI/WJKI1bkcOYVN/DgaZLddicxS0JmyCDXk0srBkeJtmo9FL2e5
	 LYwpcrJMuXSVA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Devesh Sharma <devesh.sharma@broadcom.com>,
	Doug Ledford <dledford@redhat.com>,
	linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] RDMA/bnxt_re: Validate SGE count in bnxt_re_post_srq_recv()
Date: Mon,  7 Dec 2026 11:50:59 +0000
Message-ID: <20261207115153.2995616-2-lee@kernel.org>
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

bnxt_re_post_srq_recv() copies wr->num_sge entries into the fixed-size
stack array wqe.sg_list without validating wr->num_sge against
srq->qplib_srq.max_sge.  Posting an SRQ receive work request with more
SGEs than supported overflows the kernel stack.

Reject negative or oversized wr->num_sge values with -EINVAL and set
*bad_wr before calling bnxt_re_build_sgl(), matching bnxt_re_post_recv().

Fixes: 37cb11acf1f7 ("RDMA/bnxt_re: Add SRQ support for Broadcom adapters")
Closes: https://sashiko.dev/#/bug/linux-226287cf-d29a-408d-acc1-de866781e4c7
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/infiniband/hw/bnxt_re/ib_verbs.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
index 92d8995b5895..2237d6d37280 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -2394,6 +2394,13 @@ int bnxt_re_post_srq_recv(struct ib_srq *ib_srq, const struct ib_recv_wr *wr,
 		/* Transcribe each ib_recv_wr to qplib_swqe */
 		wqe.flags = 0;
 		wqe.num_sge = wr->num_sge;
+		if (wr->num_sge < 0 || wr->num_sge > srq->qplib_srq.max_sge) {
+			ibdev_err(&srq->rdev->ibdev,
+				  "Limit exceeded for SRQ Receive SGEs");
+			rc = -EINVAL;
+			*bad_wr = wr;
+			break;
+		}
 		bnxt_re_build_sgl(wr->sg_list, wqe.sg_list, wr->num_sge);
 		wqe.wr_id = wr->wr_id;
 		wqe.type = BNXT_QPLIB_SWQE_TYPE_RECV;
-- 
2.56.1.915.g69d5ec7298-goog

