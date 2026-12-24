Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136386;
	b=mLlnvYXn0Yeaa/um66PWpWrz/X+43hgdY6nNU2k8A7tjNNas250FT6YXnMk1VR92wwix
	 M9VyccgLpOA8egivXpELH0q2LSf8pvJzf1vguo8P8vI2waDySz85s9fZRKZJq2Z7MzhJE
	 sGkDc/5ZblAvkeXh8QQy1XTyPPUXnKxGMR1Af6LBj0xmDpKaIHFWrJyzw6aMmR821CBu0
	 bG2BsKajhT+hFfvtrwRFxonWMe+3UTQvHNRZ8idzsHt5h1tzY2cmRi3bG41AOGOQNTTM8
	 MX1K7kUvYlOCZFi4uzxM0Ob6ed72uEGOliW+VZNkC0M8bBCLJTT9MgEk5qVp5Ii6Y8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=letFWxc+7DCIC8tgraUdLBGZdU1JH0I/px4iDy1+8WY=;
	b=nqQu7YRhQKLLEbz0LUL2zLqUlc96vm7wvfR/PoEp+D0XbI05DLVVApG+cgGcWZrr4I7h
	 ucCepZd+YeQO98IquqLPySoNcl2hio83XhX9RS7UMJLgmVXcNLgp0DJusVaz/WOKEfaGL
	 K8/icjWAkJPC3hIHKVo6UDLZ7k74WSx4XxFdbpQMpGzHEj1osj0VmpRWTU0549MMGf80R
	 oml/PNKihRf1OQwowwjb+MuZ9x1mN7eLOr3y3R38/ZdlsBCq669CQNynW61avj63pll7m
	 6PfK04sz110SY1TLDlM4AtkOxSMu2OLSCnOddiXS0isdSHvTWpWVfqbmHVmN0rhA98A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sS1W06ms;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC70606A322
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC70606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sS1W06ms
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so1881728f8f.2
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 10:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1798136385; x=1798741185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=letFWxc+7DCIC8tgraUdLBGZdU1JH0I/px4iDy1+8WY=;
        b=sS1W06ms3ZYUlfDZsGYB/JWJu0d4YZR/bCCIy4Rcucesry99rmHOCfT8X09nRKsR0H
         BexC10QAYGUQYZ33Ax+kdj3LjvmW2jkTvlXDbBdpE7RhkCqjiGcn4EZYWRPf7rsEB6E+
         CmR8yqPX6/rWLXEXB66gtqYG4jHIslrAxsJz3iQgMlIQaR3PkVGtFSjC7rxjrIkcVCF2
         MuuIcm1HkaCmpwCoF1zwMOeG/U4aSPy6iLQg5+vUbTmd/nFy8AX8LsiC0siU9I3V3xAo
         VwcubWhau9RnTin98YMhvCr4bEsSDk9VMKGv29EyI9NORFAfnvEuHECLotm76syIakTf
         D4Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136385; x=1798741185;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=letFWxc+7DCIC8tgraUdLBGZdU1JH0I/px4iDy1+8WY=;
        b=NdFjW0COI4/3AW5FXH6XS0tyGFIKsxIdwZu5viQPqyFJBMBBX6mCuuEHupZxb0yVzD
         //32/I1497SXtgN6vByCWVUc6ngGPPiG26W7ATWxROjOvbaNXVED61POc+9HUB/IhnxU
         Ee0ek+3meWotQtUVOTrEjjm2JZCynYeg4+cK72IOeLhc0mrbSfubfEq4LNEz4Xvm8s5s
         keYfbckZn3wHejbOT6KCWQIXwOoFN/3/mHU8pCzcKO+RPljTIuuY5U4NQ60OSloLnBCT
         qqpT4z3VRz/ThxhigqZ4rJiXEFV/CvS85j7Q17qU1E/HT7OLP3UJIiBRaJ/6KKS3kU/g
         JEcA==
X-Forwarded-Encrypted: i=1; AL+hErEHkUyNx/s8sUUPLaUsZbrnwXgkMPf6Bzgi+N3lfM3A0HbRP+hIqXuUHMtxfGtoatvmqKLslgfm2x4B@vger.kernel.org
X-Gm-Message-State: AB4q+uEXyHY47pdUxbadbtWaDc/g9YFA+z7HoCpbfrUOskHTt/OaKD8o
	uE1jIuYXQyiK21pCtuejBPzHapoGa0uDpMIoI8PTNynIiRj9tKjmcTdmEIMN+lly0eKsPRNTe4K
	SDr4d
X-Gm-Gg: AZFdTZd1vzQc67bu22/UXdD+jjTbDbXSW5k5KYameYUhaC8fxkDd6dzCNOydI7E/9ex
	6S4q1zhacd0V+apHSgeNUGyRuG+dS08AAuAhuD4WmsM1Hau7kucJ9+atrHcmS3A/Fy6TwJKjHEu
	sAJyNpCSZ8Ug1Avy0Da2u6/QDbur/ZG03G/N3Ppz5RQRqfp8PXskWN4DuHlvhn4FBYxTG9KUcO0
	H0HXI4V6qzZHffbuLmMu0ZJGUQ8ZAexeToW4Zwbz5Docex/wMYjSRaRaf0H4VH0pKKHqCIpX3b/
	a9FpOmZMdB9opUyTDHa8DArmdFzVvDfkFf3cdRx1W/Bgj7VqLx/lOhGcznBAg/VCGRISLYlMPS9
	Ew2RBlXE6CKQtsdkItg2Ss4VFZf/jv0Xs+HLZBBQTgHcX+uGbuxrSnSg4GCwiaKfmkudFa3O1g5
	3WVHCpdF9C5b9bHd2PTgl6j++8Ku934fgTy85g9fhh8aYfcijGO0B8IGppiftTw6l1CimYPvtdy
	srm8DfUsQUVX7QGsZoFVeVVbowUEvkedFCX6XWi/5SOjWthtNwzcobYCL0F1pHhmerC6GA+kVKJ
	9CUN7FISSENlHdx1dLwEqEXVhDLXiglLTC/durOsVdgkjxPQonIIa5TiwhHq/u5YFNIagEeHxjR
	C34Te
X-Received: by 2002:a05:6000:2409:b0:4f1:51d6:938f with SMTP id ffacd0b85a97d-4f151d6964amr4120012f8f.12.1798136385025;
        Thu, 24 Dec 2026 10:19:45 -0800 (PST)
Received: from [10.10.100.5] (adsl-36.79.107.38.tellas.gr. [79.107.38.36])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm17109075f8f.7.2026.12.24.10.19.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:19:44 -0800 (PST)
Message-ID: <4661b5ee-0a71-4a89-9e42-b56ca5dfe1e7@tasoulas.net>
Date: Thu, 24 Dec 2026 20:19:43 +0200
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
Subject: Re: [PATCH 3/3] RDMA/rxe: Complete over-length SENDs with
 IB_WC_LOC_LEN_ERR
To: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
 <20261219190033.1659786-4-vangelis@tasoulas.net>
 <sashiko-outbox-279780@kernel.org>
Content-Language: en-US
From: Vangelis Tasoulas <vangelis@tasoulas.net>
In-Reply-To: <sashiko-outbox-279780@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Addressed with a changelog in v2: 
https://lore.kernel.org/linux-rdma/20261224-b4-rxe-send-queue-errors-v2-3-1f7e227d54ba@tasoulas.net/

On 12/19/26 21:16, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] RDMA/rxe: max msg size check in rxe_requester() breaks UD
>    C10-93.1.1 handling
> - [Medium] RDMA/rxe: rxe_requester() max msg check misses u32 wrap and
>    dma.resid bypass
> - [Medium] RDMA/rxe: length check before rxe_wqe_is_fenced() breaks
>    fence ordering
> --
> 
> commit 2b71a0d2463199d9374261d44ac6014bb3bcdeca
> Author: Vangelis Tasoulas <vangelis@tasoulas.net>
> 
> RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_LEN_ERR
> 
> This commit adds a check in rxe_requester() to fail send WQEs whose
> dma.length exceeds RXE_PORT_MAX_MSG_SZ with IB_WC_LOC_LEN_ERR and
> transition the QP to the error state.
> 
>> diff --git a/drivers/infiniband/sw/rxe/rxe_req.c b/drivers/infiniband/sw/rxe/rxe_req.c
>> index add15708dc29e..5a79c1dd3a496 100644
>> --- a/drivers/infiniband/sw/rxe/rxe_req.c
>> +++ b/drivers/infiniband/sw/rxe/rxe_req.c
>> @@ -782,6 +782,18 @@ int rxe_requester(struct rxe_qp *qp)
>>   		goto err;
>>   	}
>>   
>> +	/* A length sum past the port's maximum message size is a Local
>> +	 * Length Error (IBTA spec 11.6.2): complete the wqe with
>> +	 * IB_WC_LOC_LEN_ERR and let the error path place the QP in the
>> +	 * error state, so the wqes behind it flush (Table 83).
>> +	 */
>> +	if (unlikely(wqe->dma.length > RXE_PORT_MAX_MSG_SZ)) {
>> +		rxe_dbg_qp(qp,
>> +			   "message length exceeds the port maximum (local length error)\n");
>> +		wqe->status = IB_WC_LOC_LEN_ERR;
>> +		goto err;
>> +	}
> 
> [Severity: Medium]
> Does this break IBTA C10-93.1.1 handling for user-space UD QPs?
> 
> Later in rxe_requester(), when payload exceeds the port MTU on an
> IB_QPT_UD QP, the driver intentionally emits no packets and completes
> the WQE with IB_WC_SUCCESS without transitioning the QP to error.
> Because user QPs bypass validate_send_wr() in rxe_post_send(), a UD
> SEND larger than RXE_PORT_MAX_MSG_SZ now hits this check first, fails
> with IB_WC_LOC_LEN_ERR, and moves the QP to IB_QPS_ERR, flushing
> subsequent WQEs.  Should IB_QPT_UD be excluded here?
> 
> [Severity: Medium]
> Is checking only wqe->dma.length sufficient when the WQE comes from a
> user-mapped SQ ring?
> 
> In struct rxe_dma_info, length and resid are independent 32-bit fields,
> and downstream code (init_req_packet(), update_wqe_psn(), and
> finish_packet()) consumes wqe->dma.resid rather than wqe->dma.length.
> A user WQE with wqe->dma.length <= RXE_PORT_MAX_MSG_SZ and a forged
> wqe->dma.resid near U32_MAX bypasses this check, emits an oversized
> RETH length on RDMA READ, and overflows 32-bit arithmetic in
> update_wqe_psn(), corrupting wqe->last_psn and qp->req.psn.
> 
> Multiple SGEs summing to 4 GiB or more can also wrap 32-bit
> wqe->dma.length and evade IB_WC_LOC_LEN_ERR unless the SGE lengths are
> summed in 64-bit arithmetic.  In addition, wqe->dma.resid >
> wqe->dma.length underflows unsigned arithmetic in req_retry() on RC
> RDMA READ retry, corrupting wqe->iova.
> 
>>   
>>   	if (rxe_wqe_is_fenced(qp, wqe)) {
>>   		qp->req.wait_fence = 1;
>>   		goto exit;
> 
> [Severity: Medium]
> Can placing the length check before rxe_wqe_is_fenced() break fence
> ordering on RC QPs?
> 
> If a valid RDMA READ or ATOMIC WQE is still in flight when a fenced
> over-length SEND is fetched, jumping to err: calls rxe_qp_error()
> before the fence clears.  rxe_completer() then discards the pending
> responses and flush_send_queue() completes the earlier valid WQE with
> IB_WC_WR_FLUSH_ERR ahead of the fenced WQE's IB_WC_LOC_LEN_ERR,
> violating IBA 10.8.3.3.  Moving the length check after
> rxe_wqe_is_fenced() would preserve fence ordering.
> 

