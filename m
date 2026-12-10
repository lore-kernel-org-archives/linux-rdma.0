Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915854;
	b=cZWiIrWb8b67vxtBZ88zjVgFLwEOJSrg56H2CgZCC9uBju68tQOREKiYUjP010ueFeH/
	 Dk/mY2+6OgtcwNF+3wgfyR+h+QS6tOfVyxz9K9bzhKaySaqecBfNPit0YaiIhAmrBsgFl
	 cnnY6i6ER70k5nt8gA5bRiUo0M2LNUePLR2doO4zoDmVhM5VpvcvEP1OR2sDFOS6+n/go
	 O4vRyzpHvhsiszlrWUiGRLqgmaWlFEumeOeZ/D02ga8bw9VPV84yx51f03UAAUDfTFssF
	 1LpKH/2/vdpkly8tfbmxV9SfXvGTCHmjCtfDPjOAbkSctt5T3Kr2RAyg75Thb73x6vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915854;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=lHVQhnE0ykYbu4sFnlwa/nLc25+lZEOuGc+PiQb21yY=;
	b=V/Hg1M5yMLTyE2W9bUa14OB2lslJfgC9kc/g/ZTXvHcB9ciPh8tuhN+tBnU+9rKEuL+O
	 gZKdotpRrGn5lRKNo3JiALWkJ4suoXP66rfaFmxCzZ6O4oWdZEDW1DR0+Re4t6whSDq1W
	 rsTIfZUqT1DjgRMIFjslVioRsEjnNjkGCXKsAnRp8AfSXb0gn/iRqEm0nKVWbq6zvRVoW
	 iYQQinfKf4+gRJUx0c/Lgma/Ba2QdS6zkV7o3s7iZQ8uTsC54afUPhcgwz/iRrod8lxFk
	 0mVRHRLcQeF3I+YsCTvcJC98dLTj5hIBRKvHxiVYiQnkRyk0zcB+H9vtt1KL+bMXXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=H1eIdY41;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F5C606A6B0;
	Thu, 10 Dec 2026 15:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F5C606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=H1eIdY41
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079acef9;
	Thu, 10 Dec 2026 23:17:29 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: mkalderon@marvell.com
Cc: jgg@ziepe.ca,
	leon@kernel.org,
	ariel.elior@marvell.com,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ram.amrani@cavium.com,
	rajesh.borundia@cavium.com,
	dledford@redhat.com
Subject: [PATCH] RDMA/qedr: Fix potential double free during PBL allocation
Date: Thu, 10 Dec 2026 23:17:28 +0800
Message-ID: <20261210151728.429266-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26087e7b803a1kunm02966ccb9a57f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTR4aVk8eGUNDTEpLTEhJGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=H1eIdY41bROgQfdJwRz3075BOmhmrq80ayb2ls8Dw/OuzwQ+Zxol5F91wkvsJFwEk1/FsycGqHmCQGJMUfIoy46HCiN4WwtThN20mqL8gIYIe6Dvseu+eiSjjBfCdFsVdmabMv00A8XhLh/+pclk4/pbn1Xmnc0J52X3fM8cRWs=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=lHVQhnE0ykYbu4sFnlwa/nLc25+lZEOuGc+PiQb21yY=;
	h=date:mime-version:subject:message-id:from;

A failed PBL page allocation frees earlier pages explicitly and then
calls qedr_free_pbl(), which frees those same non-NULL entries again.

Use only the common cleanup, which already skips unallocated entries.

This issue was found by our static analysis tool under development.

Fixes: a7efd7773e31 ("qedr: Add support for PD,PKEY and CQ verbs")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/infiniband/hw/qedr/verbs.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/infiniband/hw/qedr/verbs.c b/drivers/infiniband/hw/qedr/verbs.c
index 012a0ab98d6b..8926871bdb10 100644
--- a/drivers/infiniband/hw/qedr/verbs.c
+++ b/drivers/infiniband/hw/qedr/verbs.c
@@ -552,10 +552,6 @@ static struct qedr_pbl *qedr_alloc_pbl_tbl(struct qedr_dev *dev,
 	return pbl_table;
 
 err:
-	for (i--; i >= 0; i--)
-		dma_free_coherent(&pdev->dev, pbl_info->pbl_size,
-				  pbl_table[i].va, pbl_table[i].pa);
-
 	qedr_free_pbl(dev, pbl_info, pbl_table);
 
 	return ERR_PTR(-ENOMEM);

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.43.0

