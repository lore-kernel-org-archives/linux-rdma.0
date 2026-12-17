Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517124;
	b=R+/jqShKRCUWSdgLDt/ViAaeVTQP0q8fIp/HDd3MzdozFqiigFpTJmaenYYhn8YgqhKY
	 hvsCSaBdnXV+irQUPANKyGqyOx9g4zZCaT8U+OOCSWWl0XhhEphTz7jtSDlPQvgp4Kxfg
	 d0sf6cLC7BEmsGYZgYBhLbyczQMUOuj2Q/x0i7bn7dzKAPnVlTUGvoROkfUePFIM4RMDc
	 3mCnVuRf1T8if7QZJmc9zpN1PnOXIa2crOlNVmNV54NE63ENT4a07d9bDo2qAtPfi1XpG
	 7cVgsC4XVobib9+zTjeSe1EiosB0kzWyQHEqGOdiV2hqzoCi1uO8S52h5fqweSY9NXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517124;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vCIZ9Ggl90BPYnYec8Rr8FzgC6HEJb5vo4iYkn1wAKc=;
	b=hSq7B8SJXBhwOaLe1TrNwc5MqXVPlGKjzwUjjFsaHyWDMGAxgrnOj2ZCbOHhLYIP97tx
	 61cQT9kWsbTxq9cyLr6Q4Ja7vXyNoAwSGYnOALPDC+uplslB1gW+nYzElewFiiFo4Hn8I
	 NjMFrxzu+wkKUNFjIrHTLxQbbSZTFpd2JogpIiH/SXSIi+CY2HrEKACI37lDYCM4bc11+
	 Jc8qKlwCwJ2E1ZuFdng54mBPxKMCamTHJitd3uwPBTf1JLKwP7v7Kbq5LPYGthFtNPT8M
	 ux6c4rcMcl/LqsXBzwiBOUXCDmOKJNS3trN5hLThJiF9lihALWwIY3gnVz2n6dFpmXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUKLtiuU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AC1606A31D;
	Thu, 17 Dec 2026 14:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUKLtiuU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE5F51F00936;
	Thu, 17 Dec 2026 14:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517123;
	bh=vCIZ9Ggl90BPYnYec8Rr8FzgC6HEJb5vo4iYkn1wAKc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PUKLtiuUEzs4SPrPKKd9pHpKgBtiY7ZBkT4K0DQcAUAiT+cw8gPFT0XbzBlVqJlA3
	 PLvQSpycDLirWkr9h2sSFJHqgaICh93YBqvaWhqvTW8P6sfUtpAzXN3kdo6xnFgq/F
	 njXvgdSWimyxUa8j4u+HR56dfVwhAiSTPhdF5x6n2d2wh/avmhE8TDexCvaA0YhP1e
	 L+H2twClOioRKYuZmpLcy5Y4/ft1t/7K9GYOL8y4jaEFpIutMzGXeTSd6osx/KvRqr
	 Zc0onAOobeHV7r3SPkZkAYq9Gg8hdrGz4zVZiS2phPsvXmDYfvqX+61ZXN0jEFfiE0
	 xCZU4nJMfi74A==
Date: Thu, 17 Dec 2026 16:18:39 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Tim Menninger <tmenninger@everpuredata.com>
Cc: sashiko-bot@kernel.org, linux-rdma@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH rdma-next v3] RDMA/core: Use the CM source port in IP
 route lookups
Message-ID: <20261217141839.GY32164@unreal>
References: <sashiko-outbox-263554@kernel.org>
 <20261215224521.3840657-1-tmenninger@everpuredata.com>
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
In-Reply-To: <20261215224521.3840657-1-tmenninger@everpuredata.com>

On Tue, Dec 15, 2026 at 10:45:21PM +0000, Tim Menninger wrote:
> > - [High] RDMA/core: addr6_resolve() breaks IPv6 nexthop-group RoCE
> >   resolution
> 
> This is the IPv6 source address selection problem raised on v2. Ido
> confirmed it has always been broken and will fix it in net-next as a
> follow-up to his nexthop series.
> 
>     https://lore.kernel.org/all/20261208144734.GA1087364@shredder/
> 
> > - [Medium] RDMA/core: sport in addr4/6_resolve() diverges from iWARP
> >   ECMP lookups
> 
> This is the iWARP route lookup mismatch raised on v1. The drivers'
> lookups already disagreed with rdma_cm per destination before this
> patch. Leon agreed to handle it separately, and I've reported it.
> 
>     https://lore.kernel.org/all/20261203201026.GB31440@unreal/
>     https://lore.kernel.org/all/20261206205415.1018938-1-tmenninger@everpuredata.com/
> 
> Both are described in the commit message and the v3 notes.
> 
> Leon, Jason, I'd ask that you consider this patch despite both
> findings. They are existing bugs that are known and tracked, and this
> patch doubled RDMA read throughput in our testing with ECMP across two
> ports. If you'd prefer IPv4 only until Ido's fix lands, I can resend.

Given the number of AI findings, I'm not comfortable accepting this patch
so close to the merge window.

Thanks

> 
> Thanks,
> Tim
> 
