Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908263;
	b=mdP29FFKOigGJE0i/gTALk4DKyGWk2C2fIu0DjQqq+c5+ACTn0LIIlXv6IkNkmmX7hVu
	 8VitMBm+mwIDCiu0R9U0NJLfzJthbuP5+nbI/ReTBKhzCEemO2h6Rtm2Tq6ayKl+TfgIb
	 4pc9n+wFoA9kkClarcN8ayPefdNFJn9pNcbjkU8MDzNB6icCig+5BTDp2keHk9bx0dUqW
	 YgjgfcLNxBIfPZnvgwWG2Nd1OgA3C/3N3tNQ5GedrIq4h7l4zhl8nKezPxkwxBYFUq3SR
	 XWhEuzZR7uTQ1NdjdDfRe0uUmA985CLU8tKAsVnu8vdwQq3TU6jJT4/By/0yNuREZHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908263;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=iDHwk4qrtZeh7jFs0gh5iZW0HYz/IqNcE70IDFQ8REU=;
	b=jafUafCf9tTJwyrCr4j5Yn68hdwdiiIfJUNphxMBU1TTXH9lBXWTkhw34GcI7TFN72+S
	 1mXIdUVderqe/NBcnnXK4ZEglpgIY7WbQR/BGv2TnYGogCEWdyX2EnxEMXl54k622taFu
	 H6algpE/Po2p6ANito5zl9qgPv7q5MZsepKnvo5scZGaSYvGvubY3ue6Qx9L672eHtJGS
	 hEDIywzucd5v568yKcvif0/WPcA1TG7Dv+bqB4qWHvsTRGr/vUhgcTLHotYoww+HIk2W5
	 +dbs4W/tazvJMmiWwDQwsdJtqaoFbeTMPLUR42A7x3mt9nm7XcdCKEUhZ1HwpykHGPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6154E606A699;
	Tue, 22 Dec 2026 02:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6154E606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S12;
	Tue, 22 Dec 2026 10:57:40 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] RDMA/rdmavt: remove redundant smp_mb__before_atomic() in rvt_qp_is_avail()
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806013.1290947.2047155842901001176@otcaix.iscas.ac.cn>
In-Reply-To: <20261221075408.GD15982@unreal>
References: <179782992657.3852368.3396930963042413174@otcaix.iscas.ac.cn> <20261221075408.GD15982@unreal>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S12
X-Coremail-Antispam: 1UD129KBjvJXoW7urWxWrW8KrykCF1fKFWUCFg_yoW8Jw18pF
	4UXF4ayFZYqa17Aa9rXw42vrWSva17t345GF95K39rZan8t3WxuanYvr47uF1DJrs5A34I
	vF48G34ku3WUGF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
	vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj
	6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4
	AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07bY
	18QUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

The earlier patch proposed replacing smp_mb__before_atomic() in
rvt_qp_is_avail() with smp_mb(). On closer inspection, the slow path
already provides acquire ordering via smp_load_acquire(&qp->s_last) and
the leading smp_mb__before_atomic() precedes non-RMW atomic_read() calls
where it has no effect on weakly ordered architectures.

Remove the redundant smp_mb__before_atomic() call and its comment
instead of strengthening it to smp_mb(). This is a cleanup only and not
a confirmed runtime bug.

Found by static analysis and manual code review. Not tested on RDMA
hardware.

Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Withdraw the full-barrier proposal and submit cleanup only.
- Rewrite changelog per submitting-patches.rst.

diff --git a/drivers/infiniband/sw/rdmavt/qp.c b/drivers/infiniband/sw/rdmavt/qp.c
index 3602b9ff2..201834011 100644
--- a/drivers/infiniband/sw/rdmavt/qp.c
+++ b/drivers/infiniband/sw/rdmavt/qp.c
@@ -1910,8 +1910,6 @@ static inline int rvt_qp_is_avail(
 	u32 avail;
 	u32 reserved_used;
 
-	/* see rvt_qp_wqe_unreserve() */
-	smp_mb__before_atomic();
 	if (unlikely(reserved_op)) {
 		/* see rvt_qp_wqe_unreserve() */
 		reserved_used = atomic_read(&qp->s_reserved_used);

