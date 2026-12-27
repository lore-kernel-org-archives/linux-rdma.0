Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365323;
	b=3IDFbCO3kPKyUIW1lf+D+eXTJNJ8ixP0d0n209pOetiR1rNweKUGNyRx4Y/al2KIDnt0
	 xVG5pCG0NblCBrLVnw8hlfxcF9fv3jM+6uNI9pTIDc51EuCg5QQNxF26r5aF4GpqvcUHY
	 XWPOtLAona7k2+MMx4KEmykoBOEq9P7/OuJkF2nFjfUk/hBJkOm5lRfVP0T45hsLL4Jt3
	 9NxS3p5hwjIXe0y+zcFrIPt5adDhbIryiBSKx6Wu35Atp4VImohbWGEt+0hytAJjjwf50
	 suGs7b92Azo+000NE1PEVPnpWd9Lnk2SI0g0lg2AkbAZ6dx6IIlaZqEG/UZh+RxT9QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365323;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=92G/dkCx+Qn30o+X+iAzBbeVGYyKD3a9C1D+P3P5G3Q=;
	b=SVI+TjJQM254nLvv5oKli7E0MmO29QDPsYdNGThT8sMhjdmQpZA0AUOKDL9Pt94pZBrC
	 gQxiaV2yUDf9GysCFr7ebiqHSUO5Y39MFCBbrviTA01MPoa0FhycwA8NQZ864ATojCpVp
	 hUt2zRwP/zUT7aCOGPeTD9fZEmHc58isCNkG5NDwhp4CAYCJ9otj4FvU/Efcrm5c7K92v
	 Xq4wX59ANmH8XSF1D8w+wKQCVUTpyknrxkaHx4NiTmvypsWgC87sYNTq7IjMUhxAEekzd
	 RhyGs5MF3B8A7gpJp3Hy23quAXQk4sdLOtuBhvgCdMeW3HstWK9FaO+NMObiVLnNZfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d42pEW42;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535D5606A31A;
	Sun, 27 Dec 2026 09:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d42pEW42
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=92
	G/dkCx+Qn30o+X+iAzBbeVGYyKD3a9C1D+P3P5G3Q=; b=d42pEW42ACxQddF5WW
	BRiNYjC59tV739hskFjNfdMf+vsqgQvT2QlFZmV+Cf/eY5qAJ+m5D5yZBo2cCIdO
	jcQSpvfujblsPS4/v0zGmPCDHq1x415+85oXQ7ocfem0i9E0yQHh83K9rauV460g
	Jy24/7YY+SMPOhXRqwnnuwU5I=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wCHjZZ+4DBr6n_eQg--.32154S2;
	Sun, 27 Dec 2026 17:55:11 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Cheng Xu <chengyou@linux.alibaba.com>,
	Kai Shen <kaishen@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Yang Li <yang.lee@linux.alibaba.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/erdma: Clean up CEP on QP lookup failure in erdma_accept()
Date: Sun, 27 Dec 2026 17:55:10 +0800
Message-ID: <20261227095510.1926162-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wCHjZZ+4DBr6n_eQg--.32154S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrW3uFWDAry7ury7tryUAwb_yoW8tw45pF
	W3Wry5K34qqF43Kw4aka1xCa4DA3s3t3y7X343Kw1kAF15Ar1UJw1rGryvqF9rAFZ3Jw10
	vw1jqan8Wr1fXFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jtyCJUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2x8+0Wsw4H9wOAAA3n

erdma_accept() marks the CEP in use with erdma_cep_set_inuse() and
drops the IWCM handover reference before looking up the QP via
erdma_qp_get_by_qpn(). If a concurrent erdma_destroy_qp() erases the
QP from dev->qp_xa in between iw_cm_accept() and erdma_accept(),
erdma_qp_get_by_qpn() returns NULL and erdma_accept() returns -ENOENT
directly.

Returning early leaves cep->in_use set to 1, leaks the CEP and its
associated TCP socket, and causes any subsequent CM worker or device
teardown calling erdma_cep_set_inuse() on that CEP to hang
indefinitely. In addition, the error path checks qp->cep without
verifying qp->cep == cep, which could drop the wrong reference if
validation fails on a QP already bound to another CEP.

Jump to the error path when QP lookup fails, guard QP teardown with
if (qp), and only clear qp->cep when it points to cep.

Found by LLM-assisted static analysis.
Tested in QEMU with KASAN by invoking erdma_accept() directly with a
missing QP; not tested on real hardware.

Fixes: 920d93eac8b9 ("RDMA/erdma: Add connection management (CM) support")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/infiniband/hw/erdma/erdma_cm.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/infiniband/hw/erdma/erdma_cm.c b/drivers/infiniband/hw/erdma/erdma_cm.c
index 70c5df566d9d..ec7da5adfe77 100644
--- a/drivers/infiniband/hw/erdma/erdma_cm.c
+++ b/drivers/infiniband/hw/erdma/erdma_cm.c
@@ -1154,8 +1154,10 @@ int erdma_accept(struct iw_cm_id *id, struct iw_cm_conn_param *params)
 	}
 
 	qp = erdma_qp_get_by_qpn(dev, params->qpn);
-	if (!qp)
-		return -ENOENT;
+	if (!qp) {
+		ret = -ENOENT;
+		goto error;
+	}
 
 	down_write(&qp->state_lock);
 	if (qp->attrs.iwarp.state > ERDMA_QPS_IWARP_RTR) {
@@ -1244,13 +1246,15 @@ error:
 		cep->cm_id = NULL;
 	}
 
-	if (qp->cep) {
-		erdma_cep_put(cep);
-		qp->cep = NULL;
-	}
+	if (qp) {
+		if (qp->cep == cep) {
+			erdma_cep_put(cep);
+			qp->cep = NULL;
+		}
 
-	cep->qp = NULL;
-	erdma_qp_put(qp);
+		cep->qp = NULL;
+		erdma_qp_put(qp);
+	}
 
 	erdma_cep_set_free(cep);
 	erdma_cep_put(cep);
-- 
2.54.0 (Apple Git-157)

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

