Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098540;
	b=UWPB8HKSqKCNGFlVF+VaSIwrYExYvO8YwDKlgkMDuyfWUjDzov8dIPh0zAhaNdkwA02W
	 s5vNAS8hl2mEowbp+8mxwXAdwZs7zHnM2PfVQdgtWCPvDTUlm/4HDikD3WdFZxgz0mhK3
	 NQnxuAFL3UK0oJFLBNKqnW052dJKyOfTOuxEw6jkYCC2l0jBF1/A+pqDrIYD3CUqwRFnS
	 gB7VgVUqbcvJr2rmElMk52A9NjCwMhS3XFMjloXieO/KrOh1dqMpvIB6FYTHkZhQty4hJ
	 K+Zox6W+4a7sl04PUvOXb8syB3uXpTi1nvPb6TexVT4lhIFILdEMszWj4813dTshm5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098540;
	h=DMARC-Filter:Received:From:To:Cc:Subject:References:In-Reply-To:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=OL5RdX0hxvV+PsqgCmabaQXJnt6VRy67WLoHHUlYELg=;
	b=HLNufKTaCga6MBYQu/m5jC5E9Htn35c2WN9ZyW2WV99oc0zOIki7A21Imx1LoCdZ8Gb8
	 AddJZ+LQnABHzsrzlIhcAvoDSmfk8B8pXD0W0Q9BVm80X6L25BBzmTHr6WjPRYvWSWlfr
	 NH1G4xwm0vSym+C2vqXKIc6mNw1f9vphaIsDIavMlBV8900LyLoykr+znRqnIvGYTTpz2
	 lM9jtWf55eC7pzYwyOwKCgAn+Qhdv/ogjnEMt2WAUPn/Ra9htOg/ZCO5vlIHKcrMrSAv5
	 dnSMpK4O22qPivcEnewhrS9ZMo6zYENIMal7gQdNgIySes1CDMVxTe2W0abp8AhcLow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9BE0606A6AA;
	Thu, 24 Dec 2026 07:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9BE0606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowAAntF9dzixrEbbGAA--.18777S5;
	Thu, 24 Dec 2026 15:48:51 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: netdev-bot+sashiko@kernel.org
Cc: achender@kernel.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com,
 netdev@vger.kernel.org, kuba@kernel.org
Subject: Re: [PATCH] RDS: IB: add smp_mb() before waitqueue_active() in
 rds_ib_flush_mr_pool()
References: <179782946960.3834726.17565211227001155962@otcaix.iscas.ac.cn>
 <179807789772.179043.4414281378193436804@kernel.org>
In-Reply-To: <179807789772.179043.4414281378193436804@kernel.org>
Message-ID: <179809852301.2423894.108206306937717360@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 15:48:51 +0800
X-CM-TRANSID:rQCowAAntF9dzixrEbbGAA--.18777S5
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUO37k0a2IF6w4xM7kC6x804xWl14x267AK
	xVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2048vs2IY020E87I2jVAFwI0_JrWl82xGYIkIc2x26xkF7I0E14v26r4j6ryUM28lY4IE
	w2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84
	ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2
	z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcx
	kEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v2
	6r106r15McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64
	vIr41lc2xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxAqzxv26xkF7I0En4kS14v26r12
	6r1DMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7
	xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xII
	jxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw2
	0EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x02
	67AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU03rc3UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

I agree. The model I used after the static-analysis finding tested the
wrong condition. After prepare_to_wait(), the code checks clean_list, not
flush_lock. The proposed barrier after mutex_unlock() cannot by itself
make the waiter retry the lock after joining the queue.

I withdraw the claim that this change closes the missed wakeup. I have not
reproduced a blocked task on RDMA hardware. Please disregard this version.

I used AI assistance to prepare the original patch and to recheck the
review feedback and draft this response.

