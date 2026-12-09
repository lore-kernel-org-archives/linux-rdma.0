Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790149;
	b=dOGNGLVMwpPWTfBJdUHMibWpMoGf3R9b9s4BDINbJYg+n2Ue1+ieobdw6YJpn5jm/rmN
	 jV6ifbzQGMv3NoxfX6aN7Eu1rZngXlBXCaamI2Wllqby/1TZL8IK7k+4SxlfqqZtzOZGx
	 ZDVti+a5UVI2XdSWSa4kZtxy78InqEucKL5O2SeHoZ8YBCUN1sjNY4pqvCx4C5I2jHE3a
	 Btiy1zPGzMsGXw+KrHRVBdceKGxWRLCzb3R0p8Zuuca4AeYPmPIBSRKzjm+88iOUdSBFj
	 SuM/MthMPed+73R7OF4BTTBi80EmXuWYqvs5eFcZf3Pf4o9nyhgw7C16u6bV37cZtLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790149;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/Au4x5jfpW0cvXxU3jPvIuR8e29D0DGPpJidjaMPPLU=;
	b=hdd+EAwT97gktujHFQJS4QwPCyoTzRSY0XtdFwTNGi6N4axGiWvqoi8PLAdnXm8Tk+J8
	 t0lfNZw1dfhCbpFWeiAANKub/MjiZikKzrEhoAZT0DXG2OMV4o7ULkCh+WkovAhbm5A1E
	 WunoQ84zEq6YUXJxF+q8BoxM/O8hphB/J9Wjgo/n4dlgzXQIVn7gfdJAUVNDDqFqLvW8v
	 1p90Hnyr7idfNM4yOE6cByLHQObWHSHxfgfBx8LSVnrFetZgqzvDTctXlc8qg83D88NPD
	 5okYqBRJPJmDZZS/WSe95Lno3sSmGamW2XTGQV6VdZt5jtk6zEKcn04W0FYYEaZgegg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jPIPQ7bJ;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24ED8606A31D;
	Wed,  9 Dec 2026 04:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24ED8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jPIPQ7bJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796790142; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=/Au4x5jfpW0cvXxU3jPvIuR8e29D0DGPpJidjaMPPLU=;
	b=jPIPQ7bJztzC+7PkLRJnW80ut/ZKheD1R1/6x51W4AEaF/3ZF77FFGTwGzVkxOU8BhvolVW0XqfQp6rTrbxr2ZvtgrZJrpTme/G/eu9puNg/XGFDK4m0Ca7weu+hPpVMaBoar+v+bOw0hEZGxNtJzvGlyh1xKmuCiv5PJPH/mtY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=dust.li@linux.alibaba.com;NM=1;PH=DS;RN=20;SR=0;TI=SMTPD_---0XGr-pJM_1796790141;
Received: from localhost(mailfrom:dust.li@linux.alibaba.com fp:SMTPD_---0XGr-pJM_1796790141 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 12:22:21 +0800
Date: Wed, 9 Dec 2026 12:22:20 +0800
From: Dust Li <dust.li@linux.alibaba.com>
To: hexlabsecurity@proton.me, Mahanta Jambigi <mjambigi@linux.ibm.com>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: Ursula Braun <ubraun@linux.ibm.com>,
	Wenjia Zhang <wenjia@linux.ibm.com>,
	Stefan Raspl <raspl@linux.ibm.com>, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, Wen Gu <guwen@linux.alibaba.com>,
	Tony Lu <tonylu@linux.alibaba.com>, Simon Horman <horms@kernel.org>,
	Guangguan Wang <guangguan.wang@linux.alibaba.com>,
	linux-rdma@vger.kernel.org, netdev@vger.kernel.org,
	Hidayath Khan <hidayath@linux.ibm.com>
Subject: Re: [PATCH net v9 1/6] net/smc: bound the wire-controlled producer
 cursor to the RMB
Message-ID: <axjXfPBLPy2U_grG@linux.alibaba.com>
Reply-To: dust.li@linux.alibaba.com
References: <20261112-b4-disp-0287c16e-v9-0-e5e8fa688177@proton.me>
 <20261112-b4-disp-0287c16e-v9-1-e5e8fa688177@proton.me>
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
In-Reply-To: <20261112-b4-disp-0287c16e-v9-1-e5e8fa688177@proton.me>

On 2026-11-12 07:59:35, Bryam Vargas via B4 Relay wrote:
>From: Bryam Vargas <hexlabsecurity@proton.me>
>
>smcr_cdc_msg_to_host() and smcd_cdc_msg_to_host() import the peer's
>producer cursor from the wire into conn->local_rx_ctrl.prod without
>bounding it to the RMB. smc_cdc_handle_urg_data_arrival() then uses its
>count as a raw index into the RMB, so a producer cursor past
>rmb_desc->len makes the receive tasklet read past the RMB, and
>recv(MSG_OOB) hands that byte to the application.
>
>Bound the producer cursor count to rmb_desc->len when it comes off the
>wire, for SMC-R and SMC-D. Leave the consumer cursor alone: it indexes
>the peer's RMB, which can be larger than ours, so clamping it to our
>RMB would under-credit peer_rmbe_space and could stall sending to that
>peer. Conforming peers are unaffected.
>
>Fixes: de8474eb9d50 ("net/smc: urgent data support")
>Cc: stable@vger.kernel.org
>Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
>Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
>Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>


Hi Bryam,

This has been stalled for a while, can you send this patch as a standalone
one instead of part of patchset?

We have many people scanning for the same bug with AI and sending
duplicate fixes.

Best regards,
Dust

