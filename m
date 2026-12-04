Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370425;
	b=PlrW4OTkEjTAp2GLpCJ2zNGtI5SfGfcfiBFvsT+PIfzLsJh4o/FypD10XXkn3WcGdosO
	 X5lJOGSsTqETsNAL68aI98Qqfn6X2XPL152K+P8ljMuyOYv4DbAQ9ZtjEC2FV7vme47fn
	 6Ph3xcrDEA2TXrX9fnZH+3QNCN3e++fAdKFpyxYw6XywQGnanIXnlUgldqbpLyeOObHl5
	 Amd66ZBcRIQD6JCuCtobAngsQ6ah01igdVeki24WIHTe2CYNhkZ5k6x2ixJz0RSafp7f2
	 3RK7g+HnRHKGj/FhkqgxLuhrFE2V3S1SfUn25E6ONLbnEKKNjnOwXz2lzRnVcqC5CFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370425;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=n0ntw1IES2pjyhxhbw/HNb1VG4bUS85asGYuLsdYF1s=;
	b=Fa8LLj+bByueOy2BZCTgI1+zs8e1iePU/q+cH6R5vXMFLojhSGf5i70qMt7d4VTGp4LI
	 +R4HW5nljh5cDfXsCrwSjSB8+Hijz6LIgcD1bxKkIY1QT3g+0wAGv+uM9FplP9Tp+nEmu
	 XlGtBY6lillv32cKXWBqTERZmql8kBh7Zv2umWrZfPmwIh4QmmFQKkVQDnSfV5zoWryTG
	 3PES7+No02GGXaEqA0jAqfl9g4QFgIdlotW8IPQ5sMIkEwS4lujAmJZCJKmSx8AntdNNF
	 sq/9ubTdvV1dtWrXOIZKtcPPENnSw91wm4FB/Y1xkHXPQPlA9IQzJM7EIy4Eaet1uoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="nRAg/CF+";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F469606A32D
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 07:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F469606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nRAg/CF+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=n0
	ntw1IES2pjyhxhbw/HNb1VG4bUS85asGYuLsdYF1s=; b=nRAg/CF+4GoHlfecsL
	CPfBGvewGGbTCwQk2h5IIPU7DFE1zfCwvEyyDXCucsHiJfKM5lckc2JCcnGti2bk
	AhaBKNlzION5jtHXbZW2ukSkVSY8q3HXtwRuLQczb5Q7crVy9eirBwrGTsCGljlG
	9yBapEqtxKsz4jmGC7UK9RJp4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3P4DObxJrxkr5MQ--.64535S2;
	Fri, 04 Dec 2026 15:46:24 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: sagi@grimberg.me,
	mgurtovoy@nvidia.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	ogerlitz@voltaire.com,
	rolandd@cisco.com
Cc: linux-rdma@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] RDMA/iser: Fix a resource leak in iser_send_data_out()
Date: Fri,  4 Dec 2026 15:46:20 +0800
Message-Id: <20261204074620.1573327-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3P4DObxJrxkr5MQ--.64535S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uryxCrWUCw1kJFy5CF4Durg_yoW8XFy8p3
	47GayjkryrXFs8Kw4UArW2vrWUWan5Ca4UKFyFk3sxuFs0v397tF40ka47KFy5tr4DCa13
	Xa1kKa45WF4kJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07US9aQUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RBvD2sSb9BkvwAA3A

iser_initialize_task_headers() maps tx descriptor address
but leaves the mapping active if data range is invalid or
post fails. Fix this by calling ib_dma_unmap_single() on
error path.

Found by a self-developed static analysis tool and compile-
test passed.

Fixes: f19624aa9200 ("IB/iser: Simplify send flow/descriptors")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/infiniband/ulp/iser/iser_initiator.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/ulp/iser/iser_initiator.c b/drivers/infiniband/ulp/iser/iser_initiator.c
index 8c2063a50243..64a1d5665b27 100644
--- a/drivers/infiniband/ulp/iser/iser_initiator.c
+++ b/drivers/infiniband/ulp/iser/iser_initiator.c
@@ -454,7 +454,7 @@ int iser_send_data_out(struct iscsi_conn *conn, struct iscsi_task *task,
 			 buf_offset, data_seg_len,
 			 iser_task->data[ISER_DIR_OUT].data_len, itt);
 		err = -EINVAL;
-		goto send_data_out_error;
+		goto unmap_headers;
 	}
 	iser_dbg("data-out itt: %d, offset: %ld, sz: %ld\n",
 		 itt, buf_offset, data_seg_len);
@@ -463,6 +463,9 @@ int iser_send_data_out(struct iscsi_conn *conn, struct iscsi_task *task,
 	if (!err)
 		return 0;
 
+unmap_headers:
+	ib_dma_unmap_single(iser_conn->ib_conn.device->ib_device,
+			    tx_desc->dma_addr, ISER_HEADERS_LEN, DMA_TO_DEVICE);
 send_data_out_error:
 	kmem_cache_free(ig.desc_cache, tx_desc);
 	iser_err("conn %p failed err %d\n", conn, err);
-- 
2.25.1

