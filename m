Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829506;
	b=06xBgmbPG3uDKr3D5Ba1L9auROcwlASW+GwTR3KTgOu6J2JteIGAv/+D9bFwFixixYzz
	 d7NCRa5VWEJXv1okFbrJUyn4YZtFYsQLN9DCXcgpwaOagfE/ZoLwHoPHVzVsT+9XKAQrE
	 56pLfNCrURp3pJQGbljialbpC4KQe8bpMRW3jf2lpbfigm8R5QNKFqf4/SGPsCEdg1rw0
	 T5vy9c2hp3zMexr2EjmS9okuDDA2K/jqm98OJ8QQmPQP4N8XtWb/O3Fx60VVWyyZrMU0E
	 iC7ONZ+Q0W0Aqz3PB6JyfJ4/7zAnEF11gLLvLVM8IrgFrrxbkPDV+s05xCHLk3b/Nog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829506;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=mMpkBg6wYUVYpkA2+4BXGYrn0DCwFcz7DL3Kubm4TRc=;
	b=MqggitmLnujfhbn6dDa32DrEcDzMmwajcNpjUW/1SBn5FnuR1IoE/EJOrj3rDTDJhHlR
	 DClSpwzv2u2AUXAGS+MWWdgeWfCUpVhF7xrcdzRtmN7Bl6dKgkMKryKV3Jce2lcB60vTN
	 bK/1yGFlShw9bNV8O1YLu9u+Srw5ZGkEZ/J6yqb649TRD8c726WaNzXBGy1aJwd0I1BYF
	 XBCAWm2shZ91lmzAE324Fc7ashRi38JnXMiTiTP/Tnl6m9CoeTDxJh+HiM+ZqxT2QCtPC
	 O/ukkxC6rdD2ePscqw39I8Gtomb3v9qLJ0I9gABYUxFU9bsDz46uRMrsGZIjKx+64SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793BC606A31A;
	Mon, 21 Dec 2026 05:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S15;
	Mon, 21 Dec 2026 13:05:02 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Allison Henderson <achender@kernel.org>, linux-rdma@vger.kernel.org
Cc: rds-devel@oss.oracle.com, netdev@vger.kernel.org
Subject: [PATCH] RDS: IB: add smp_mb__after_atomic() before waitqueue_active()
 in ib_frmr.c
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946959.3834726.17763956132490940743@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S15
X-Coremail-Antispam: 1UD129KBjvJXoWxJF1UCrWxWrW7Cw43WFWfZrb_yoW8Wr1kpF
	42yr1akFZ5Jw4Iy395Jw18X347W3Z5Cw4IkrW093W3Ca12y342vw10kw4UGF1FyrZ8J3y0
	9w45Aas7CFy5AFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07
	x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15
	McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2
	xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E
	5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAV
	WUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj6F1UMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZE
	Xa7IU5mfO3UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Insert `smp_mb__after_atomic()` between `atomic_dec(&ibmr->ic->i_fastreg_inuse_count)` and `waitqueue_active(&rds_ib_ring_empty_wait)` in `rds_transition_frwr_state()` (`net/rds/ib_frmr.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `net/rds/ib_frmr.c:48`

```c
	    old_state == FRMR_IS_INUSE) {
		/* enforce order of ibmr->u.frmr.fr_state update
		 * before decrementing i_fastreg_inuse_count
		 */
		smp_mb__before_atomic();
		atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
		if (waitqueue_active(&rds_ib_ring_empty_wait))
			wake_up(&rds_ib_ring_empty_wait);
	}
}

static struct rds_ib_mr *rds_ib_alloc_frmr(struct rds_ib_device *rds_ibdev,
					   int npages)
```

Analysis:
missed-wakeup defect in `net/rds/ib_frmr.c:46-49` (`rds_transition_frwr_state`).

Verification:
`herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
--- a/net/rds/ib_frmr.c
+++ b/net/rds/ib_frmr.c
@@ -45,6 +45,7 @@
 		 */
 		smp_mb__before_atomic();
 		atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
+		smp_mb__after_atomic();
 		if (waitqueue_active(&rds_ib_ring_empty_wait))
 			wake_up(&rds_ib_ring_empty_wait);
 	}

