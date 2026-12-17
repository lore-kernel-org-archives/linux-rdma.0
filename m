Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533361;
	b=HGWhlb3ChL24Jc3q2D7yUXJ6QVPyl2q2EpZzT0dAmWd0L/pvSIbSBCRg23GkKqRS3NcL
	 1uqhW2wMAAi7oiFU5oAM9y+kh3ebi9omqwTL3AH1+pChx2TN0Z3wR1mXlex6bN7I2SF+J
	 rwIZfUDnJ7S34QmsDveY6iE5rhfVuP4j3PBaD7Cajh4LWooSi4DLNn51mLxNRGL6FTP3J
	 /RTvoE4yoRoCX/lzWvRGpCyI9sibCF8AZgn2q142Tua51jnMI4BZk+oWnmcpqJRWiWO2u
	 FgOKA6rpYAngl3q9x1yMN/SDV5+gPmNQpbbzUsQJYEV8KzlniMPSIe2Wb/Rqz+f2k5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533361;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LdXIp5J6XTJD7PURck7+F5ACLjrAglMR2rHC5hbAvh4=;
	b=NrGOaUXdzuL8yxQDk35zaBZbQWF17rd5g+Yv9udbo3/IynZJuh9JJcaorLRRNIykuAel
	 slKB35gviNsX1DD0i2OA0BTE3dgPDB8TH2654DOMtEkL/B8ZlzzQd3D9xSWQeimttuxGY
	 PIF3jLxdYej5In1bc7CC5dGJ6rD4VcprqtOSoQ4C1v9D9mIWGm3G5XY6U2nUTGAYDUV8J
	 XNXugFgNcICivSp9W/0uPoBRRXbXBeC82Raf3F9xZfN6qc8iVWRKq89SmXvahNSkUogom
	 ChmyySzdohRCLnsUv/MFj++szy6e6TAy82vJ4SVl7Nna7fTWfoWnu0ACdniZ9sMpIxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjZcCTEe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1EC606A33F;
	Thu, 17 Dec 2026 18:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjZcCTEe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797533361;
	b=SkS+JCMvlBXpeYOiWAueTIhizZSxgxEk867h8qENzn6N8dVzNCNPnDHYvqbnx9KLtTn4
	 RDTGR5LPYaknMWoNziDHbobTbR26UcTK+v9mmwM/B2VsuvRJocNaSnwyMsSl6HiQ4E0PF
	 qKpZkTk+vKpkYxWuhpyLIC4Cf7y3p6mTyBhU6KfXv2clRu2vmXkpW4pgglqj+cO6jDuV2
	 EnOfvraZm10wRTtIi8613RZgKZJ+wmguHzDnSG8geDBiKYQVoYWO+pzq+StwZgowjSLkd
	 sXNS6eSN39zqKomgBPRo8KHEHwiCxgjfzwY9SREi1DVPar0xqSwxqFCa3ziXSFaM/zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533361;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LdXIp5J6XTJD7PURck7+F5ACLjrAglMR2rHC5hbAvh4=;
	b=yCTUOypuCZ1ZyJcerBkD6rj47pQ6cJdH9Rr7HON2M5so6JhtQSn6rpFCe6g8lGtH02pY
	 2ugAAvuOXwUJrv2/zanz2w+5QcHhPpwY6PTXNGM27ZitSNGsLO32gPp82lFrMppSF3+1S
	 gypo9tWhCcblyN+/D63m4XlqWW9v5MbiD/WV4v/3/R1F3RD7gG1IisybxsimwnU1Ix9Ma
	 o/YAgWsWEZdrBEdktPAYGrs2l5BOycdTC0P+c3PKP/FygH+b/w8glP8jxmofvGQ5BrDQT
	 4cXDfjufMRmxcNTPXcM7kxRU8taKIXgEdX9hFZY6qPKDubCO9Qwgdffr7nA9VXw8Jfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1FF6B1F000DD;
	Thu, 17 Dec 2026 18:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533360;
	bh=LdXIp5J6XTJD7PURck7+F5ACLjrAglMR2rHC5hbAvh4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WjZcCTEec9DPkmmvLY+LbQZXKAEDk0hzarxnunR4CjyF35qtRAzMUpUDK70MtEXo2
	 EqnLIhtQEzIT++O2o/7auGmNTzyObx2BVxzTFYDZ5AMal3zbDkupHO9bFj8PFMFtYf
	 C1U7bW+QA+JB5AN89jdlqrZX2wAwh/RqeyS+x9NEjFGBPNB4F8Y/7WsuspSV6TsPFB
	 77kEdshk6vWMesUqiTc6+CMQVbhO58Ns1gNfV/RGplAWNV6V9eJGcP82QyfsMf/TX2
	 5v4qscbkpuULARTf+MnYUjWxvSgeTNA+MrHZj/zFTdxP22ITc1vSrzNHnPAq9dKkOR
	 g1o5/FBnV2sIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3AFF41208;
	Thu, 17 Dec 2026 18:49:19 +0000 (UTC)
From: Eric Davis via B4 Relay <devnull+eric.davis.broadcom.com@kernel.org>
Date: Thu, 17 Dec 2026 10:48:59 -0800
Subject: [PATCH rdma-next v4 01/14] RDMA/mthca: zero the MR allocations
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-uet-ib-core-v4-1-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
In-Reply-To: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Margolin <mrgolin@amazon.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Eric Davis <eric.davis@broadcom.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797533358; l=1380;
 i=eric.davis@broadcom.com; s=20261014; h=from:subject:message-id;
 bh=o+JUksad8JOZrg0n1RrhkbECynC6JfJKgqA7z5E2lQk=;
 b=aJQ20jscqfmjL11/hxXCYzj/0Bu3NexPrhMnShcC5muEUH/EaKTtpgpn347jdo+I5qO7uJQCS
 2rFVfWeylUyDt5bstkCWwxdaLqLuu8SiINFtLBMIxXzGba3+f5NbfbM
X-Developer-Key: i=eric.davis@broadcom.com; a=ed25519;
 pk=uy3oCTOYBipIPjryXGMynBmtPvbO6qN2FOrduzpiI4A=
X-Endpoint-Received: by B4 Relay for eric.davis@broadcom.com/20261014 with
 auth_id=1186
X-Original-From: Eric Davis <eric.davis@broadcom.com>
Reply-To: eric.davis@broadcom.com
Content-Transfer-Encoding: 7bit

From: Eric Davis <eric.davis@broadcom.com>

mthca_get_dma_mr() and mthca_reg_user_mr() allocate their MR with
kmalloc, but core expects a zeroed ib_mr from the driver. The
UVERBS_METHOD_REG_MR ioctl doesn't set mr->dm or mr->sig_attrs, which
the write() command clears, and mr->dmah is set only when the region is
registered with a DMA handle. So on mthca, ib_dereg_mr_user() can kfree
a garbage sig_attrs and decrement the usecnt of a garbage dm or dmah.

Fixes: 5b2e45049dc0 ("IB/core: Add UVERBS_METHOD_REG_MR on the MR object")
Signed-off-by: Eric Davis <eric.davis@broadcom.com>
---
 drivers/infiniband/hw/mthca/mthca_provider.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/mthca/mthca_provider.c b/drivers/infiniband/hw/mthca/mthca_provider.c
index 8989e572e32c..81231cbb4893 100644
--- a/drivers/infiniband/hw/mthca/mthca_provider.c
+++ b/drivers/infiniband/hw/mthca/mthca_provider.c
@@ -824,7 +824,7 @@ static struct ib_mr *mthca_get_dma_mr(struct ib_pd *pd, int acc)
 	struct mthca_mr *mr;
 	int err;
 
-	mr = kmalloc_obj(*mr);
+	mr = kzalloc_obj(*mr);
 	if (!mr)
 		return ERR_PTR(-ENOMEM);
 
@@ -874,7 +874,7 @@ static struct ib_mr *mthca_reg_user_mr(struct ib_pd *pd, u64 start, u64 length,
 			return ERR_PTR(err);
 	}
 
-	mr = kmalloc_obj(*mr);
+	mr = kzalloc_obj(*mr);
 	if (!mr)
 		return ERR_PTR(-ENOMEM);
 

-- 
2.56.1


