Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516874;
	b=HIkB4VsOPqGerrimaXiEwKt9n7oMsIwon/tthtthyY8Q1sQgV1mV5GQb1TPciXCH5AFJ
	 WtpsHd7v84k051NT3d1N9G5dUMigeDbgn4qciTuH8ZPwd7VTCUxDKWPycppfUPsGaRsot
	 d9Y515Ce/okYBRTsAqmQX6cQGzSKNwPnFLpu2wkNsXDKJF/oLRxAEc/ez9XQjTaW3YodD
	 j2v4/XlmLtaTtCWObe4s+YbsHHbgnFoJhcIbcJWE4dylY0DPX0P6pN4x80hxblwuX40mx
	 AqSmHiXHqoQH4R4mG4pTd6pewa74YOYGskCINTpTTHwk12bX80kgja5bGeDgz7GnTfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516874;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=TeCWKo45FeucnA3GVmIc2ZylC5mE7TuivT2sNhjawS4=;
	b=z6CtN8ybYerPW8xmEarGn3BzbH232AeiPqxOtgJLsLVI7DbIV+Pzk2+DlBDZMSvy8GHm
	 ilKVKBoJ5cia0QjrzUa0DeVztP4zrzIUo+Nl/tKkdnps6zxUMB6ajCtlNI2nica/7h0CE
	 P4+uppbiEis3Di8XHX/cJkrcYqAp4uWeBjsrsNJgbdaJJAJV0UDGPvdB55EUTwS2IzQ6k
	 psBelPjb/OQrrNi6LTdLq1Uw1EqtxDIhUVlogHpVyoRUhWzQXn04Voo2UCOsCDMb31MuR
	 iS4poWAD4DtSMGcHPZZbhnmEBjWpz6qud6bQmaNWCrWBgOa2nlQs06nKjqHBInJ7ufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHxufS0l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1D5606A32C;
	Thu, 17 Dec 2026 14:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHxufS0l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5301F01564;
	Thu, 17 Dec 2026 14:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516874;
	bh=TeCWKo45FeucnA3GVmIc2ZylC5mE7TuivT2sNhjawS4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bHxufS0lmZNaNWRQk76hyxe65fDrIYqHPlHYOrhq1M2yMYEMwXwxVjUtJSb9SjbkG
	 PvwZEcb3yY9GWzv30kz1O17a35dqxlVFn4Al+f67WUm84tKkhOenZqKYxyDvzQlgn/
	 k1gl77XYOs9KO7EtpTNQoivJO2I5C/3uLM4J2DrFujBODBnzdnCaHbFygAv2Vk3bqV
	 F7GUlalX4uLLbqe3cnIzNNiqALotOjh0YiYV4jshlfkpBGDo1A5VUaZVHHYnBDbIUw
	 qVFkMDUsaehTh3R1/2biUu6KLgIDX0WdRcFiDT4QF1GMJj8jxdDxfAy1UPIzum262S
	 xptoTBWxEa1JQ==
Date: Thu, 17 Dec 2026 16:14:31 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Eric Davis <eric.davis@broadcom.com>
Cc: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH rdma-next v3 11/13] RDMA/core: extended memory
 registration
Message-ID: <20261217141431.GX32164@unreal>
References: <20261109-uet-ib-core-v3-0-3e7e7ffed2e9@broadcom.com>
 <20261109-uet-ib-core-v3-11-3e7e7ffed2e9@broadcom.com>
 <sashiko-outbox-206354@kernel.org>
 <CAMouMYLdU_5yphFCviPKUUieMDzo+ozVyAs+CJXTkh-0Zq0bYg@mail.gmail.com>
 <20261116110620.GG11319@unreal>
 <CAMouMYLBxdDRC4znpsirQFWRVubXvpr+sRa_30srC8Y+u-LQZQ@mail.gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMouMYLBxdDRC4znpsirQFWRVubXvpr+sRa_30srC8Y+u-LQZQ@mail.gmail.com>

On Tue, Dec 15, 2026 at 11:50:30AM -0800, Eric Davis wrote:
> On Mon, Nov 16, 2026 at 3:06 AM Leon Romanovsky <leon@kernel.org> wrote:
> > You are adding fields that should be NULL, there is no need to set them
> > and sashiko is right there.
> 
> OK, v4 drops ib_mr_init_core_refs() and its callers.
> 
> While checking that every driver zeroes its ib_mr, I found that mthca
> doesn't. mthca_get_dma_mr() and mthca_reg_user_mr() use kmalloc, and
> ib_dereg_mr_user() already reads mr->dmah, which the write() REG_MR
> never sets.
> 
> I'd like v4 to include a small prep patch switching those to kzalloc with a
> Fixes tag, and documents in ib_device_ops that a returned ib_mr must be
> zeroed. Let me know if you disagree. Note I have no way to test this driver.

Send these patches separately, they are unrelated to your work.

Thanks

> 
> Thanks,
> - eric


