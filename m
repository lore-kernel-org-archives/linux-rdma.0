Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809939;
	b=yrgg6gkqZIC69bHVGnEo6BbK+xM+SQanVlowEXAWANGSOr9Rsng99IQ891YXa5UVnCnD
	 lYR1Pc2/rhhxgsNLrTC+vprxwP4xNKLLvpq9xDa20rt05+BQ3RaBuHpdbxGLNllmNINAO
	 kiiNwnalBWv9+GySvDXjAlbI1Qgz9hZjpLpibKcXVmIifrHHPYIXEkrePgZguuSikx4Zr
	 qDX0ru4lDkk3itPc9F7cDHVo5uPnmPS7uL2TbZu4s9AbFumQnx55epnsBuhvKBNBmNA28
	 YGVOmC7jTGnZO136op2MgwVFXv4o7lKvFQrOI6Nbj5W4wq6UkOCvXZWH+xK5bw6+HOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809939;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yWJ2DeyKwX/dNR2zKPkGTbOxjqNJcW8zpnumZlTPHso=;
	b=qB18WtuzVKBw+ANP3RDVVAdQpqu+WCgOW+QOi6+m5USWaqPsuotxXr0Zv6vylWjVI0fc
	 EzMoH5oa/ayhpH+2tLR+kJiOdOkQyJnrYbDgo1w9VXwu3L9U1doM2E9Ys7vYIhIfMyZen
	 D6D4emtF4xQqQOb4Vyg53wHcPJDDmd80iKojAPhi39gLNmXiOj4XGTTpfgY/vQu5zNks6
	 OnYXijwBuT74wY/44czxZY9eVe3227u1cs0rV8PkFnhOErl4GD0adHgSsFBmkFHUq72IR
	 j7GZYLNjLi86Pgvk+R9xvyTzkullc1XDLNtLB2OIkxiTVRhoxaxnBNt4MyUre+BovJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FypkzzxG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oRTZOPPR;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A7E606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 09:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FypkzzxG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oRTZOPPR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796809938;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yWJ2DeyKwX/dNR2zKPkGTbOxjqNJcW8zpnumZlTPHso=;
	b=FypkzzxGjAXUs5pYVy1+cZWBsDOnpDrC4x9I5xu+ZhLwuNl+1q3Y/4+eMyWcS1gW8je1m1
	SRNp3C/l5Y/BewZxeNdBbT7oNzmCQVqm5To+/LKwgnSMOmDLrGK4iGwkMnXn5BXtdcFSqQ
	3VapLQXTCtwVtgd81irKjjv1BG8zSiM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-115-pqbfG8N0PWCFSBR7y87DFg-1; Wed, 9 Dec 2026 09:52:16 +0000
X-MC-Unique: pqbfG8N0PWCFSBR7y87DFg-1
X-Mimecast-MFC-AGG-ID: pqbfG8N0PWCFSBR7y87DFg_1796809935
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso604692f8f.0
        for <linux-rdma@vger.kernel.org>; Wed, 09 Dec 2026 01:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796809935; x=1797414735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yWJ2DeyKwX/dNR2zKPkGTbOxjqNJcW8zpnumZlTPHso=;
        b=oRTZOPPRx01AhEKCfDocNPt7pqMqzSmArVg1VV7oFNk7ddbLzQD80E3BbhUEXzORls
         ld6a7p3QOtYNpaHpt2vqG186cQYu1Qe21loPp+jis90iVrlMZH5uMebPZvLtczzT5xno
         XtbXFktJOqIPXpFyMxmT4/Yhc8Yw/l7PL6hYbpG3J3evj0g7kpATGsBpTwVLiweluD+X
         t4pCrToMZ8MrRQ41500w39eh0aYU6MgDULo68RCnL6lk/FxQfc6MyhFzrsgXaK/rRexE
         oHw+y41eYJH93kYxiOVsKWxExLf+x9g5yAqzw3EnTYeHeQMPV9OWbv4DQAb+R3Ou8dpd
         pidQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809935; x=1797414735;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWJ2DeyKwX/dNR2zKPkGTbOxjqNJcW8zpnumZlTPHso=;
        b=H1LQ0a9l5dJEw+JjSctSluMKCb1PUSMld8NKwQMEtxOdo397d6nKiMlng8p/R+zl7V
         Js/qkWqG5BE8dVeYBQKHQjaTVoqtktsQTcEOqG7QDZeKSlkawjlkZPecbledDoJ2+EUc
         CdNcH7x6pZxmu1g6pGfjdTR7DbKcAvptDfxf5dRiM4CQTNYd4tQ6ieT1up4yTl2FY3Ii
         7hWzeaX2FfH5TEFhDyzVTEGgApkrHCo6QQbeAT3l8uMksL+vy8dVWQDjOAL+7fQ8tsRp
         T0TvUHSEebLOSq4b0OHFRcZkIKolQd/Wd17/xMNpqXa0O0c0olqrDgwsC+K62Uv/37T6
         64RQ==
X-Forwarded-Encrypted: i=1; AL+hErEJPemud1hb0onr4noTFwBogs2PG2riFF+PCi7uL1SYfP8M8Avama2ANJv26fO/kAD2+CSsVgAYM0ZS@vger.kernel.org
X-Gm-Message-State: AB4q+uGURcMPrYgrJ55EUcPncoURePKgUZXWJvbTSC6b6cIVBBdRqdno
	KVKU3fuXk4RRtQYbga6zVguOOgVGuk72s3lx3Xg3AItEiJVstXjFsIeT5FWXviI0gxsd68vx5gP
	lwGyNHrWc7n32BoVoIMBjyww6OiQ6o/BorGpqV7CRD7QIKjRwTU7nMhFO2qnxekw=
X-Gm-Gg: AZFdTZfp5Us3wAaoL/ZGuVKtCl0Q3yWYbweYjqBisJqEfg45Is/bAdcLoql4bNq2Ca8
	pVlH3tqv8B7FAAgXMBDsxvdDypYNWaffImWbg4TfRImnGkYfUhelUzuIqDDy6PcSl+35Izo14nU
	b7idgGmZ+2Cujz9ZmBPFuBikl0PhSrCdqcEV5tn4Kx4Yt0aZuVm0afp7Yij4lpDZnRNSFl31AeW
	OK6MIYpUXSL3RZ4dKJqTzfN/8xTpfovFBYfpnFgUi04kxmbPmQ6fUbE8hxs62kPGHfJgAu0GmgB
	ZuxEhwoYJsL3t1XWeDl/RbPMwjpC+A7+n2bYzKvMdOhcO/Xchpf2LrWVJj6KKWGE7U24PSD4dek
	p2/atX9wLTxzxbp8KY6pN6fvePnzNZ8NoVnNAXEXxQkqEmN9cyHHJHaBFt2mjRbBG5LXk6Iob9W
	KB20fptvm20J3aRuzNetrK/MQek3f9dXQdyZSBf/gwFEg=
X-Received: by 2002:adf:f9c6:0:b0:4dd:46df:f17d with SMTP id ffacd0b85a97d-4e049f8a500mr3227472f8f.40.1796809935175;
        Wed, 09 Dec 2026 01:52:15 -0800 (PST)
X-Received: by 2002:adf:f9c6:0:b0:4dd:46df:f17d with SMTP id ffacd0b85a97d-4e049f8a500mr3227445f8f.40.1796809934656;
        Wed, 09 Dec 2026 01:52:14 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5b17sm3595798f8f.15.2026.12.09.01.52.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:52:14 -0800 (PST)
Message-ID: <a242393e-d159-4be3-836b-f2820220e324@redhat.com>
Date: Wed, 9 Dec 2026 10:52:12 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: Fix the missing WQE count of large
 striding RQs
To: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org,
 tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, dtatulea@nvidia.com,
 gal@nvidia.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, saeedm@mellanox.com, saeedm@nvidia.com,
 tariqt@mellanox.com
References: <20261202121422.3422569-1-tariqt@nvidia.com>
 <179630022795.3146.4180735893350917415@kernel.org>
 <willemb.13e7e16e1d0c3@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <willemb.13e7e16e1d0c3@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/9/26 03:08, Willem de Bruijn wrote:
> netdev-bot+sashiko@ wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 0 · Medium: 1 · Low: 0
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your reply
>> (one such reply per series is enough).
>>
>> - [Medium] The commit message says "The ICOSQ is already sized for the
>>    UMR WQEs of the whole RQ, so posting them in one refill fits." That…
>>
>> --
>>
>> net/mlx5e: Fix the missing WQE count of large striding RQs
>>
>> This commit widens the missing WQE count and loop counter in
>> mlx5e_post_rx_mpwqes(), and the umr_in_progress, umr_last_bulk and
>> umr_completed fields of struct mlx5e_rq, from u8 to u16. Before this, the
>> u8 truncation limited each striding RQ to 255 posted WQEs even when the
>> ring was configured larger.
>>
>>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
>>> index 1586cb2404c01..63ac293bfceb4 100644
>>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
>>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
>>
>> [ ... ]
>>
>>> @@ -933,11 +933,11 @@ static void mlx5e_reclaim_mpwqe_pages(struct mlx5e_rq *rq, int head,
>>>   INDIRECT_CALLABLE_SCOPE bool mlx5e_post_rx_mpwqes(struct mlx5e_rq *rq)
>>>   {
>>>   	struct mlx5_wq_ll *wq = &rq->mpwqe.wq;
>>> -	u8  umr_completed = rq->mpwqe.umr_completed;
>>> +	u16 umr_completed = rq->mpwqe.umr_completed;
>>>   	struct mlx5e_icosq *sq = rq->icosq;
>>>   	bool reclaimed = false;
>>>   	int alloc_err = 0;
>>> -	u8  missing, i;
>>> +	u16 missing, i;
>>
>> [Severity: Medium]
>> The commit message says:
>>
>>    The ICOSQ is already sized for the UMR WQEs of the whole RQ, so posting
>>    them in one refill fits.
>>
>> Now that missing and i are u16, mlx5e_post_rx_mpwqes() can post up to
>> RQ size - 1 UMRs in a single refill. Before, the u8 capped that at 255.
>> Is the ICOSQ sizing really enough to cover this?
>>
>> In mlx5e_build_icosq_log_wq_sz() in en/params.c, the comment asks for
>> (PAGE_SIZE - (max WQE size - MLX5_SEND_WQE_BB)) useful bytes per page.
>> The code does this instead:
>>
>> 	useful_space = PAGE_SIZE - mlx5e_get_max_sq_wqebbs(mdev) + MLX5_SEND_WQE_BB;
>>
>> mlx5e_get_max_sq_wqebbs() returns a count of WQEBBs (up to 16), not
>> bytes. With 4K pages that makes useful_space 4144, which is larger than
>> PAGE_SIZE.
>>
>> So the estimate reserves no room for the page-edge NOPs that
>> mlx5e_icosq_get_next_pi() inserts. For 10-WQEBB UMRs that is 4 NOPs per
>> 64-WQEBB page, about 6.7% overhead. This calculation dates back to commit
>> 0b9c86c78586c2. The 255 in-flight cap has been hiding it until now.
>>
>> Neither mlx5e_alloc_rx_mpwqe() nor mlx5e_xsk_alloc_rx_mpwqe() checks for
>> room in the ICOSQ. Both just advance sq->pc and write sq->db.wqe_info[pi].
>>
>> c->rq and c->xskrq share c->icosq, and both can be refilled from empty in
>> the same NAPI poll. Two paths lead there:
>>
>>    mlx5e_xsk_disable_locked()
>>      mlx5e_activate_rq(&c->rq);   /* while the XSK RQ is still active */
>>
>>    mlx5e_rx_reporter_err_icosq_cqe_recover()
>>      re-activates both RQs
>>
>> I could not find a valid configuration that actually overflows.
>> Power-of-two rounding and mlx5e_mpwrq_validate_xsk() seem to keep the
>> footprint within the ICOSQ. The margins are thin, though. For example,
>> with non-ECPF, 4K pages, umr_wqebbs = 10 and an XSK RQ twice the size of
>> the regular RQ, the worst case is about 4081 of 4096 WQEBBs.
>>
>> What if some device capability combination does go over? Then pc - cc
>> would exceed the ICOSQ size, and in-flight UMR WQEs and wqe_info[]
>> entries would be overwritten. mlx5e_poll_ico_cq() could also credit
>> umr_completed to the wrong RQ, and this could underflow the u16:
>>
>> 	rq->mpwqe.umr_in_progress -= umr_completed;
>>
>> Would it make sense to fix the useful_space calculation, so that the max
>> WQE size is in bytes, before full-ring refills rely on it? Or should the
>> commit message be reworded so it does not depend on that sizing?
>>
>>>   	u16 head;
>>>   
>>>   	if (unlikely(!test_bit(MLX5E_RQ_STATE_ENABLED, &rq->state)))
>>
>> -- 
>> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202121422.3422569-1-tariqt%40nvidia.com
> 
> PTAL at this Sashiko finding

Also it's not clear to me if the blamed commit actually caused a regression
or was a missed opportunity for improvement. In the latter case this is
net-next material, otherwise this is probably worth for stable?

/P
