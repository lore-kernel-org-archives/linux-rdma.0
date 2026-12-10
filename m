Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898636;
	b=rGhG7C1OTRF9djyUS4MyZA/cxRAP0sIYTyeHclKlvtWJZjZdprXN4RKo9kyfBx4A00/P
	 41M0Oq0y52CyV7p2fWavr4wTWzLYwclXwESlTF+5ZIypHnLcSOL8HtVCVyeKTCSWBYzF2
	 glysREJCR54yGy/mOIi/wx4UPN952TT25yZ5iasO/7NiIhThLM7oj4a2neQIwLRoTaYPI
	 Gu1TJVR5viRhjBwimqzH2lDMSd8JdvZfw9K20mvj3YQeuUcu1Rj+gGJiCZbuvMTeZLSC8
	 D0GTVluzvkB5CuNvU1Y/3u+ipdE48lmfeeSx5So4+dqL8Zp3RL+aw/klvxKM9GKkRyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9+kwBkGZrG5aD9KkPyjLfygCXFyWS87SsrpzZcXkFVc=;
	b=AAc27tCUHt1gVx0psVU3ne30nP+c1C2mBgncuMxVcq29cJk5ZZiDhRu/K6QVdoO63ttT
	 ltBE2g9B6c3iYGs+u+PGe1oLcWjQU3CP4zxRb8oNMpPnjR3oz/m+LOlbzt3PMCcW+wlmP
	 2zLa0PLA2HnmyphvPzilTcjqmR3HYEe9pGW3YChaCL78pr89McEKp7/aWa6yySSRLbaiJ
	 xHmtc02EfMI49kSxz46LWQyzjp/pEgB8HogK5ATLyXaikN74uAZRQpgaJqVLxQ1pIwXLL
	 wAhy/bibyYlWYWvgO2ejQQSF6U6+wVhWwBMQnZJi6hP5EIQiDXL/BgWGml+ROGCJmMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SMYwsDDF;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9A0606A325
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 10:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9A0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SMYwsDDF
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48df4f7ccf4so103231f8f.1
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 02:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898635; x=1797503435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9+kwBkGZrG5aD9KkPyjLfygCXFyWS87SsrpzZcXkFVc=;
        b=SMYwsDDFrhdKxbN8YCL684AgZ5plqEAVnbafzS1JpwHTrrHbwiOADLgAPdqlcCNRAy
         wWOIoeXtVSmmpv3E++85oRv08c0tYS8+Isbk1q0gLKZKzlHy3mXfMQUEcv+qz8ONUCQL
         +y0bnW2H7LT8C4UsCxBhy65M/yiM3/6pLBp8lmlnP6m2f0HmuKtF26xr+f6aqSc47KOt
         lQSh6Stje19Rn+arUp9RQ4ODXr1Bwj2xPMi/g3pIgol5mdEBrVXJRXpxvYRan8laNk3R
         sgGC4qBTWkepjnEhCfwsozQcmlfR1HdV4aXXNiSgPzNPoGp57qsZc9HTJeLp64QUpDlb
         qouA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898635; x=1797503435;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9+kwBkGZrG5aD9KkPyjLfygCXFyWS87SsrpzZcXkFVc=;
        b=F9pfVU5SXzXjUIA9DK+n8uPYdujpWNYUMogmhGvLJSxNBpgdpnu0n1cTspXS0mdsqn
         P9f4vFpJX5/xTBKruiOgk4tPjvC+Hbj7aT2OQ2++lqXDuKTE+Vxxto45thUhTlahXLha
         miS8zjDEB5z3l4jKFu8EkAFazL2y0KE7CLtGRlH/goSC3bdfWnUlFTL4LO1JU/la1IQ1
         Z4Tb/6hPv7DwuYW241aclgy4XFH/Q8dxY3vbTv6Q+AV2c15PPgWz60hphZuLeUaB5xQp
         T9fKyWJTSMZcIrTL+L77fcZ0+kzzDMlIDTaW8n8mWgauBPCvLnPFnZR0BxAy2pduzV4y
         prOQ==
X-Forwarded-Encrypted: i=1; AL+hErGlfkTm8M8gNkJaLSzTBoyQflQf1Jfe6xmYITDEUJb+OqDfHLhxbp0dz60Yhl1QXc/x6J3ViJMr98zy@vger.kernel.org
X-Gm-Message-State: AB4q+uEsbTBXaOIjvMWfygtkD3mHkGk4INC/tnZKta4OoXXdA0VTnCI/
	LYcpE+NYPYZ8swmUQmBEqcuQzfGUcDO0Dm0oECq7tkpQczFthc08eO60
X-Gm-Gg: AZFdTZcm+AuKCvLNK9SnOPrfYHp69XoJvpZaquBch/bQlYlIsXAfdI0hNGMSeXO5O5S
	0n/IAQijoOwRxFd7IPAODJEfa6bgyoF3b+Yao3Q0uslU4mj6+MhVe9soYuHoSlN+uqbW943ylDW
	XoOm5HH/ubGP9kNYhGB+QvkYy0taUgHwHZCqSgnBJ1jah6hUSIUSFBf6a/u2+eLVwdTAZAE6gJH
	CIjqrouSJEp+jxQ14tHaUpu4LYU5ETvYzGmWxMCoCwcsktaDNg7DQfbSezZsr/Qy5dV8fCerC3V
	QPKiviglDJ+/K8g9+jKJZnr8Ky1ULAdjt+KJCdBRCOlhmYcCXbaDd+CqMPSQ6JAR+xmvtfqBSJr
	0vReDBvI0VOEEATzC5LxuTObsusA0VeSwBhkA/jn8fmzJfidrEr6Royv8M3FdH6q8azRlpTofM4
	O/Y0SjrZniukQN6B/C1kxqlzVLuG2leWkvNKR8CZswKJSNJvaNqgZPW5Tvj6XVTjf1EJTO5g4S7
	W1XDcFaMKjF7947goWffm66xCDfU83B4VRxWj+XCqn583+Syai63y3YPFxgapiuEA7KuhgyH/3A
	gaRu/lOIXEkNIZFFoWO5YZ3EEvuWQgdcx+vg5V+egxK/YaNNMu1kbNUk4UEozgILmaolQqMrVy/
	Bn42dey0GTMHGtOZ2Utg=
X-Received: by 2002:a05:6000:26cc:b0:4dd:a1ee:20a with SMTP id ffacd0b85a97d-4e0f1618e2emr6665602f8f.0.1796898634645;
        Thu, 10 Dec 2026 02:30:34 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm12217248f8f.43.2026.12.10.02.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:30:33 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Abhijit Gangurde <abhijit.gangurde@amd.com>,
	Allen Hubbe <allen.hubbe@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Boyer <andrew.boyer@amd.com>,
	linux-rdma@vger.kernel.org (open list:AMD PENSANDO RDMA DRIVER)
Subject: [PATCH net] RDMA/ionic: sync the query QP buffers before reading them
Date: Thu, 10 Dec 2026 11:29:05 +0100
Message-ID: <20261210102906.119398-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ionic_query_qp_cmd() reads the query_sqbuf and query_rqbuf answers
written by the device right after ionic_admin_wait(), while both
buffers are still DMA mapped (DMA_FROM_DEVICE); they are only unmapped
at the end of the function. The driver may read stale QP attributes
returned by ionic_query_qp_cmd().

Sync both by unmapping them before reading them.

Fixes: e8521822c733 ("RDMA/ionic: Register device ops for control path")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/infiniband/hw/ionic/ionic_controlpath.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index a6f8699f8d2c..b29e7f0be65d 100644
--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -1756,6 +1756,13 @@ static int ionic_query_qp_cmd(struct ionic_ibdev *dev,
 	if (rc)
 		goto err_hdrdma;
 
+	dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
+			 DMA_FROM_DEVICE);
+	query_rqdma = DMA_MAPPING_ERROR;
+	dma_unmap_single(dev->lif_cfg.hwdev, query_sqdma, PAGE_SIZE,
+			 DMA_FROM_DEVICE);
+	query_sqdma = DMA_MAPPING_ERROR;
+
 	flags = be16_to_cpu(query_sqbuf->access_perms_flags |
 			    query_rqbuf->access_perms_flags);
 
@@ -1801,11 +1808,13 @@ static int ionic_query_qp_cmd(struct ionic_ibdev *dev,
 		kfree(hdr_buf);
 	}
 err_hdrbuf:
-	dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
-			 DMA_FROM_DEVICE);
+	if (query_rqdma != DMA_MAPPING_ERROR)
+		dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
+				 DMA_FROM_DEVICE);
 err_rqdma:
-	dma_unmap_single(dev->lif_cfg.hwdev, query_sqdma, PAGE_SIZE,
-			 DMA_FROM_DEVICE);
+	if (query_sqdma != DMA_MAPPING_ERROR)
+		dma_unmap_single(dev->lif_cfg.hwdev, query_sqdma, PAGE_SIZE,
+				 DMA_FROM_DEVICE);
 err_sqdma:
 	kfree(query_rqbuf);
 err_rqbuf:
-- 
2.53.0

