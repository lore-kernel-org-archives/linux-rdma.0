Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798904855;
	b=Q6h+1p3zXkkLIMKXwJ611NOyG54wd9jTBNZ5mW3nfpwngSMiLZQ98uaNXNh7ag6yf8o0
	 oEBZZQK7IYdC9p/MYYADqipm/NvzlWjpXEnFYXHBdNBR4n6Wh6zChHBXI5OZFHBkYK1ML
	 nxQEV5rBptzHtxMpO7CbaWzdmtenFnnILKGRRyLQ4V0ukqGjuA606FB4e0iAC0bxJoMq/
	 1w86Kfht3BCHDW+JpO1G0MDKEgTIUvjgV7HGyI2qc8xuU4uLl1zLkLGBIzk+yn9mkMkzE
	 v6GsJBoLAGZG9VCwneF+vmavUp1Sj+kUtJBWFEjqzfeTLzEBPFJdqFAVtFIckTECETw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904855;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=grCesnREjV0OzM3RxpbC5Yc6c76clzOxh0X9arHbUh0=;
	b=otxOeLOa40QTsY3a8vJ6zl4OBEUM4Lyl+Y/SaSDw1kXy60efe0SZ6uw4lNWnDfww3+hF
	 tNEnCZOvSHJle8A5auhfquIJ58CDbDb0kyT2bpYoPeJLgjmsga+8+w5QSZ8gSbRtV9IgW
	 VtFvzhtgsXhKTdVzfSC07L3xNAu4RxfffdSFQvv5VehXXus8jW6iaa7rYYhV4+Q1qAfJ+
	 EXIUwetC84nD0DtyrEylMo4gSyB7JRXDpABgu7FwMhub0sFWWGHmILmoew9B72pNhrokg
	 F2nY6ULk+xzh6DEanJNuxfHqsPPnyQq07/hzJEoPYUwbmu5ToJ2en3hwaIMUvYiGSLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hj1Untcf;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A719606A683
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 15:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A719606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hj1Untcf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=gr
	CesnREjV0OzM3RxpbC5Yc6c76clzOxh0X9arHbUh0=; b=hj1Untcfh9VPG8ejPh
	owXh+2qprPGf36dhPi3783AibdZLcgQNfBS+mPK2UDA/yc3VOCdsY1ky1cTxzU+e
	D4nVstOjhRqVA/OePrAngRRDniimfzGN28fwbu31zo/5H4FBu64IMrfA576vMV6l
	LoYfGL4QMtWKUqMh1U5HgyPBA=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wBXNhL6GzlrS+cpTA--.39882S2;
	Sat, 02 Jan 2027 23:47:07 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: yishaih@nvidia.com,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-rdma@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] RDMA/mlx4: Free proxy buffers of all proxy QP types on error
Date: Sat,  2 Jan 2027 23:47:05 +0800
Message-Id: <20270102154705.1634067-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wBXNhL6GzlrS+cpTA--.39882S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZry3uryxtr1xKrW5Wry8Xwb_yoWDJFXE9F
	10vrykt3WUCa1xA3sIgr1Y9FZFy34qgw4rXwn2q3sxJ3y3Jrs5Xan2qrn5X34DX34UKa1Y
	yrZ8JFyrCFs5GjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRtkucJUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hsunGs5G-v4QwAA3O

create_qp_common() calls alloc_proxy_bufs() for three proxy
types, but the error path only frees the buffers for one case.
Use the same check as the allocation and destroy paths.

Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/infiniband/hw/mlx4/qp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/mlx4/qp.c b/drivers/infiniband/hw/mlx4/qp.c
index ebc0985c9362..2612433a0262 100644
--- a/drivers/infiniband/hw/mlx4/qp.c
+++ b/drivers/infiniband/hw/mlx4/qp.c
@@ -1238,7 +1238,8 @@ static int create_qp_common(struct ib_pd *pd, struct ib_qp_init_attr *init_attr,
 			mlx4_qp_release_range(dev->dev, qpn, 1);
 	}
 err_proxy:
-	if (qp->mlx4_ib_qp_type == MLX4_IB_QPT_PROXY_GSI)
+	if (qp->mlx4_ib_qp_type & (MLX4_IB_QPT_PROXY_SMI_OWNER |
+		MLX4_IB_QPT_PROXY_SMI | MLX4_IB_QPT_PROXY_GSI))
 		free_proxy_bufs(pd->device, qp);
 err_wrid:
 	if (udata) {
-- 
2.25.1

