Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136267;
	b=dl+2UcfA2AyuZZCRORFlylPThVDzGzqkoY4EWaT4MNzenbIVKnotva5e6MAH5imPODCO
	 ZjheqsGbcTJrRPVLJXxrKyUJCM35zcnEnLxyEE0CmD3J85vq2ZqfjGNnBvbDXoMAqr96X
	 A3rDWEr+2D64grFXWOUYEzr/vfLWWp4067TT2+ShDTMoL8BsSEMQKNhCC1zbQAg2z/hua
	 N6faXwvl9IUkEuzFUFhFbW3GR+9qPM+WHdvMsJhs2Gd3CAUW35MtGPvKPrmh0luBzWoCU
	 Agvrf5SlCrWyZAa3TP59ZXC8hj7AEZjnsHAza8UMzdlRj6eFSRWuLx87YM90HCGP5DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+sKx0R9D05mx9IE277mTZMxdZabmRkkzRKcuqJ0igBI=;
	b=vAscVsj+7ZrB9f09Y8umUreO/A6v8Rn8EB/YRQlbfUKpjKw5eOIMIzj0SDU20z7SZR+s
	 Z0oI9C5lNWK5lVt12eN+v89H0iYDvu26UPAytSNw1WLbl8S1zJmddWss/spBaYxnZxxSq
	 KxM/LpM7DzXTmGttofbib4OzTScmhpCr2egoHx6XhEw5DbOpMADovpPGXAb0Vccye16wv
	 HxcJZsPAgV/iZP6estba/7nEsMr/9/1QShYGgWXUFdP4egr9Z7/jqLPyjgTKaPIPjLFVG
	 jDg1odC3Q1Xi72qrr8Z5qq8s3Y4tgv8CNLd86cl4U3DsuzdpxK04jyFggYDsFjHnatw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p6X2F9BL;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFD3606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDFD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p6X2F9BL
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so1900155f8f.1
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 10:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1798136265; x=1798741065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+sKx0R9D05mx9IE277mTZMxdZabmRkkzRKcuqJ0igBI=;
        b=p6X2F9BL1H4MyecxRjYXD/VJT9RntnquGshl+GNAJRC8GP84FDAkgOpdpGdhodX4iK
         0bK8+mlzdgfkC2h6cvEat2U4mT08kAXLu2FuC4zypRVtJSp7zkSVY7fxac0METWoXJgF
         CfTRDoghjHTLIxqq5DkjVwDFredlEN2LqbWl4/zysjR3KfZQo0WevmTYwByeF9o+372U
         /kPg5zbUhaPl0+VdBgsOy4icZZZH/IO9SlZmVj+SXymZCcWcXAxVJIIr254XehbZqcLx
         tMQf5BmGBdCxbz5rXMzxXCgmdqzDPL+U8XWpAwC8DWqaJucjftgoQKk8XFlr2y8a88tv
         RBsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136265; x=1798741065;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sKx0R9D05mx9IE277mTZMxdZabmRkkzRKcuqJ0igBI=;
        b=QGqFTSj+92c+rtV6uHituwUWBKt+7s2aL6p5jwGXrg7vqpWjcZKDVmcgFoLkizLbtY
         IDWI0UbQ0hVvIq5IJ3eGYnmdD+S2e/G3bJsQZ1vfS0aYnJCYaKKfcDirOggVyyusHqqI
         +SXCeuYDyMUjjJ1wbsjpJuLBl9EMV1Mn1TI2SrZlKQuOYpSPwMvNanWlDtt73RKSxoG5
         A0GS/uGbBsXHLJdCLBr2iGgEZjDn24vS2zoIC7uFjiEFuSxhou3RaP30d2lq5kaWJn2Q
         bjvs9tVKOb4H0T5Nx15Tid9twep1iVolWyndG7gJqACd927oKyrgZeQhWikcGR95Cw7R
         Lzbg==
X-Forwarded-Encrypted: i=1; AL+hErHPcboOTftssutXumsb2QNr6ysqHgf6N3iLOP0bRWz5Tysm6i6lH2PDiVZEkOpBD7KXE4INq45m1BBs@vger.kernel.org
X-Gm-Message-State: AB4q+uFDByeQeITrxb7d4OEq4xyTxZPJVLHcDXLQvIO3qknoA0tG9Bbv
	GT4saRKy5rG/hy3ahSbmcTi2UI2mPBr+9hak0jH3RZc7Ga7UCjC8mdxXbiwpLWPZhfI=
X-Gm-Gg: AZFdTZeDzqlJOttaILU1FzlQK+RYR39o0BfGuDAq3p8by9z6+rLXioINPReID6B5kZ4
	iMXL4E+7Zx6RNJ+0qOlfYxjnHW58Vd/88XaE9bVANIx0xEVzhVhhNxZepws1l0zbnoLo9PSpG8u
	usVvS2CCgeQfYn9vB3dMpkZu3WqXtmZ3nSYoIYRnUyvezuhdWuPFqKFgV1kmZYb+fGWWg+/f64y
	woVnlyuCg4dCX2H/zf5s0q+XtyEYvI3FJDlkpANX+lG677SYXmqqSaudy2spR21oa8QsldQeDYj
	bUzJoOPnHGo+Yf0k992z5fjqMwCkqq+ujtWTfzxqmNiMwJGAGtIfE3SJ9bUC2Y1NPff4PD2ggdo
	/F0LeYmL4r9l0CfQm7dqWMsiN/4MH6/E7h9/vB+e2hhEE2HSfWn1Tozy7aRJgVWIbScAuJ98gWd
	5wc2s/8RDxeIaPqo5B3fBUq5KNERN7u9yCMJ7sMc4f6ugCopZFDZcepRq1jJTXrAlhPUQGT94ng
	OWmsNEFkhWjATg7sh/MXTRT3o4bnzEiBPvxUrAVfCGtWQEMaB73yN6708nhH4DiIqkH3XBLn3W1
	aB5J2havB6NcLyCFHNwtn3lbRVeWs44COairbRHaLler718DkzHAoEp1GXUJE+RTV+ileygrA8S
	+Ld8o
X-Received: by 2002:a5d:5f52:0:b0:4f1:5645:637 with SMTP id ffacd0b85a97d-4f156450750mr1172053f8f.5.1798136265100;
        Thu, 24 Dec 2026 10:17:45 -0800 (PST)
Received: from [10.10.100.5] (adsl-36.79.107.38.tellas.gr. [79.107.38.36])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm34217300f8f.58.2026.12.24.10.17.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:17:44 -0800 (PST)
Message-ID: <f4795b15-8e8b-4b5e-8bef-49ebe4029da9@tasoulas.net>
Date: Thu, 24 Dec 2026 20:17:43 +0200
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
Subject: Re: [PATCH 2/3] RDMA/rxe: Return -EFAULT for an invalid MR lookup in
 copy_data()
To: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
 <20261219190033.1659786-3-vangelis@tasoulas.net>
 <sashiko-outbox-279778@kernel.org>
Content-Language: en-US
From: Vangelis Tasoulas <vangelis@tasoulas.net>
In-Reply-To: <sashiko-outbox-279778@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Addressed with a changelog in v2: 
https://lore.kernel.org/linux-rdma/20261224-b4-rxe-send-queue-errors-v2-2-1f7e227d54ba@tasoulas.net/

On 12/19/26 21:09, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] RDMA/rxe: missing Fixes trailer for commit c1a411268a4b
> --
> 
> commit 4f784d88b787a2594a974f67d7dcb09ae617e2ce
> Author: Vangelis Tasoulas <vangelis@tasoulas.net>
> 
>> RDMA/rxe: Return -EFAULT for an invalid MR lookup in copy_data()
>>
>> An lkey that does not reference a memory region valid for the
>> operation is a Local Protection Error (IBTA spec 11.6.2), and
>> must be completed with IB_WC_LOC_PROT_ERR. rxe_requester()
>> already handles this by expecting finish_packet() to return
>> -EFAULT, but copy_data() returns -EINVAL for an invalid MR
>> lookup. This sets the WQE error status to IB_WC_LOC_QP_OP_ERR
>> instead of the expected IB_WC_LOC_PROT_ERR.
>>
>> Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>
> 
> [Severity: Low]
> This fixes a regression introduced when rxe_requester() started mapping
> only -EFAULT from finish_packet() to IB_WC_LOC_PROT_ERR without updating
> copy_data().  Should this include:
> 
>    Fixes: c1a411268a4b ("RDMA/rxe: Move local ops to subroutine")
> 

