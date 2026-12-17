Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510465;
	b=FylPvUbvvcQmojkFENwuAg/GReYR9Km1gOBzoIaNUOitXjEiySvzOnP5PR74dKjxBziF
	 h3aRcjy7GJxCOMCV6gSaMgxEUzoUb05Rl+/TNbniIUqz3gQmOkNvpJLjuXyo/bgfuw9fl
	 0J+3TziEhVTTko8dd5rUP4LtxIePBqBseaRv86+93IN2PeeZTds4d4G0bWNSTDhoD7Eup
	 pw8cMG8XgPrvo1ZZP3bTuI+nPb40Dm2PLMTK/geaqdeBIF0axAM+h/y0xAZDRcxaWVtc5
	 c6sgrPNJcqvuPL/wb2ktP+Crx042soJS1IJE4ihBpBImrR/Rn9dvlgD0dBX+8KByTxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510465;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4qqObn5GNbbvcyL/6tMNww2HXgjnax0UWhWQLu+af+U=;
	b=tKg2dWwTPBUykfDuOhpfKO07Syj9ep1/9wWHrNJLKdmAP9LB083geHWf57JuvsyF01pA
	 p89+uIlfLMfV1fcnED1imODwmNf4nA6CigLeuFWeSlWm+gDO+a3igc2W5J2Wc4itOKNPa
	 rT2wltNglzU03PFI92jNs0zwwu8BDMg/PCyZ7PgZXKLYOlMj0RMbR/KRO4BL/aN7cyc6+
	 s6jE9pLuYl/7BcN0XcbioHhfHRvxsvLcMm0eyo7ZpJOOZj8dLDnFLxdBIb0WQLTu1426o
	 e5PRt8SRhf0ceQHh6xHl1pAOrXbD6XcdlOcuMjONXcA4Ygpf6R3oz2o3tt7NsVgVHpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AsAYTH/g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB29606A31D;
	Thu, 17 Dec 2026 12:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsAYTH/g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DDB61F01564;
	Thu, 17 Dec 2026 12:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510465;
	bh=4qqObn5GNbbvcyL/6tMNww2HXgjnax0UWhWQLu+af+U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AsAYTH/g/0JjxqSMENxcCCxZO9FJwZmVbZZNQWPDAu8Llrn166O7h3dwnfypejPQe
	 b5jOlrbnneFPwYG+JlOp5osEBBvzE3YvB5wLOZeHmRPyzhn9uFOq8Y9h/EEG3qYp7r
	 6PNjuHgWDqGfR0ATKNGMt7wsKWlMaUP16kZ3Gau5+ykDjl+IWdu+MGJgKCYa3MdKo0
	 Y4fhGMbsWkSXzvIVXaRTnO0ex5XOjCG6Jzdibn73DSm5VeEkd8lswv6S0t4lEAyx1i
	 1OO4KH3bso7BHnYNvKl0ljPk1Fvv6GSFID8YeL6mCgTB5r7SAa4xUtV/yQJhamG8x0
	 ke+MG6aOCwqqA==
Date: Thu, 17 Dec 2026 14:27:40 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Yoav Cohen <yoav@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
	jholzman@nvidia.com, omril@nvidia.com, ofer@nvidia.com,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/1] RDMA/cma: Don't write the CMA header for AF_IB
Message-ID: <20261217122740.GS32164@unreal>
References: <20261217103451.GQ32164@unreal>
 <20261217115117.30388-1-yoav@nvidia.com>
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
In-Reply-To: <20261217115117.30388-1-yoav@nvidia.com>

On Thu, Dec 17, 2026 at 01:51:17PM +0200, Yoav Cohen wrote:
> On Thu, Dec 17, 2026 at 12:34:51PM +0200, Leon Romanovsky wrote:
> > Based on my understanding of the IBTA specification, the current code behaves
> > exactly as specified.
> 
> CA11-7 covers the RDMA IP CM service IDs. AF_IB uses application-chosen
> service IDs, and cma_user_data_offset() already returns 0 for it, so the
> caller's data starts at byte 0. cma_format_hdr() then overwrites that byte.
> 
> v2 (<20261213181107.37439-2-yoav@nvidia.com>) adds an AF_IB listener
> fallback on the passive side, but an unpatched receiver still rejects a
> patched sender whenever the first byte is non-zero. If you'd rather not
> touch the receive side, would you take a doc note that AF_IB private data
> must start with two zero bytes?

I don't want to touch this code, especially for AF_IB, which modern
applications don't use. Which application is "broken" now?

Thanks

> 
> Thanks,
> Yoav
