Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693931;
	b=Ea5oGblolXv5E1MVGPf0jQywGfFC4HEKfsFJHOxRw1jUBMzl6hrUWs1RsDdgkGeIvgGx
	 LP395VpmESk4wKV4lrCIBMxBWmBi0SUxE/kFqDhSNobUrNJwdTXlmPhJ7XGEceoITu4bs
	 nWVI/Gqd4xZDRTyGGb8cIgROUtuwuaTckJF1U4h66gEkpOaDR6UTk+gZ1aIsw83VjI9uV
	 6MRO8gkcFLr+ZCrUbpYfxsPoNT+14EPgiXQHPpZVI6Mr1OEMosdX4j+7FwETMKgr13Rxh
	 cHYBOrkeIWuBui+37TmHCgg3uL6RvIEr9BcitpIFR5oAlXhNIsoSbCTPv/eUCD1Rbfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693931;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8K7Mbp/BoMVwMSJ6H22kc+dbhxPkUyQDGMh4j9mUM4Y=;
	b=wcjdiWMmVdAfFkM3UEXoAS/iHBlsgU8cZYuiJBQ0fAdP1jqHqN/toAB++SrD0+kvFpKG
	 p6bDz+KHJ10HFBO4lX0ydtmIaYBC5lWLB8QIbzyf6XV6e7w70wp9SmGUoJ9TAKEk72dBm
	 t6rABAutWqrum6MJ0dSYPFS1xhwLJJbSn+MjM/lwo/nclQrHHv0YeDBQQKSRciSEexZ/2
	 QlMj3DqTerhCFsNCqouOrnlsb7v0xeGRad9YxNB968e5y7qc7sc3yD3kVKr/SwZUFsW6b
	 zkF9Snwr1cPZxxcow2OOxDHezQLq0vvju5XcCXsmofjQYqNcZpVNfIDOyZVxZTxaD5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hAHmXcaH;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB72606A31D;
	Tue,  8 Dec 2026 01:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hAHmXcaH
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796693926; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=8K7Mbp/BoMVwMSJ6H22kc+dbhxPkUyQDGMh4j9mUM4Y=;
	b=hAHmXcaHLERamZpfurwqnA8Dvxd2wHH/mBVSQ4GJu1AZqO4LBM/nc8tuvIyPMWNHunonngz7xSzdFciC6zHvRFo2sjn4nxEfRPWrRTnEjVJQ3oVEfGYapvv70oNwj9dVN2olZ5/C5AsMAC4duwF3mITQPbH7CmVW9+Xd8BoqOdg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R681e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=dust.li@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XGeER6P_1796693925;
Received: from localhost(mailfrom:dust.li@linux.alibaba.com fp:SMTPD_---0XGeER6P_1796693925 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 09:38:45 +0800
Date: Tue, 8 Dec 2026 09:38:45 +0800
From: Dust Li <dust.li@linux.alibaba.com>
To: shyckless@gmail.com, alibuda@linux.alibaba.com, sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: pabeni@redhat.com, linux-s390@vger.kernel.org, tonylu@linux.alibaba.com,
	kuba@kernel.org, vulab@iscas.ac.cn, willemb@google.com,
	horms@kernel.org, edumazet@kernel.org, netdev@vger.kernel.org,
	guwen@linux.alibaba.com, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net/smc: deregister the MR when SG mapping fails
Message-ID: <axdfpWyD42Yokxxp@linux.alibaba.com>
Reply-To: dust.li@linux.alibaba.com
References: <20261207-smc-mr-v2-1-84586876eece@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-smc-mr-v2-1-84586876eece@gmail.com>

On 2026-12-07 15:35:27, Suyuan Wang via B4 Relay wrote:
>From: Wentao Liang <vulab@iscas.ac.cn>
>
>When smc_ib_map_mr_sg() maps fewer entries than the SG table holds,
>smc_ib_get_memory_region() returns -EINVAL with the memory region
>still allocated and its pointer left in buf_slot->mr[link_idx].
>The caller only undoes the DMA mapping and frees the SG table, and
>because buf_desc->is_map_ib[] is set only after this function
>succeeds, smcr_buf_unmap_link() later skips the buffer.  Both the
>MR and the pd->usecnt reference taken by ib_alloc_mr() are lost.
>
>The stale pointer is also harmful: a retry takes the "already done"
>shortcut and treats a memory region that was never mapped as valid.
>
>Deregister the memory region and clear the slot before returning.
>
>Found by code inspection. It has not been seen triggered.
>
>Fixes: 897e1c245773 ("net/smc: use separate memory regions for RMBs")
>Cc: stable@vger.kernel.org
>Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
>Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
>Reviewed-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
>Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
>---
>v2 is Wentao's patch from November, resent with the review comments
>addressed, since no new version came:
>- Add the "net" tree to the subject prefix (Mahanta).
>- Drop the malformed Assisted-by line (Dust, Mahanta).
>- Say how the issue was found (netdev bot).
>- Add the Reviewed-by tags given on v1.
>
>I found the same leak independently and checked the fix. Compile
>tested on x86_64 (W=1, no new warnings).
>
>v1: https://lore.kernel.org/netdev/20261104022812.1484233-1-vulab@iscas.ac.cn/
>---
> net/smc/smc_ib.c | 5 ++++-
> 1 file changed, 4 insertions(+), 1 deletion(-)
>
>diff --git a/net/smc/smc_ib.c b/net/smc/smc_ib.c
>index daaa8a72da90..fa21d269196e 100644
>--- a/net/smc/smc_ib.c
>+++ b/net/smc/smc_ib.c
>@@ -735,8 +735,11 @@ int smc_ib_get_memory_region(struct ib_pd *pd, int access_flags,
> 	}
> 
> 	if (smc_ib_map_mr_sg(buf_slot, link_idx) !=
>-			     buf_slot->sgt[link_idx].orig_nents)
>+			     buf_slot->sgt[link_idx].orig_nents) {
>+		smc_ib_put_memory_region(buf_slot->mr[link_idx]);
>+		buf_slot->mr[link_idx] = NULL;

I took another look at this. Since SMC requires full mapping rather
than partial mapping, I think smc_ib_map_mr_sg() should clean up /
unmap on partial success, similar to smc_ib_buf_map_sg() [1].

[1] https://lore.kernel.org/netdev/20261204055639.228261-1-mjambigi@linux.ibm.com

Best regards,
Dust

