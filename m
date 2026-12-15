Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364596;
	b=3JpsD+BUllIfTDmS2rATsWzRP4iOu60stkMhef58jIWZvr6e/9nAoVxAfjz99pCyqH+h
	 hSf7SE7S8h8JJBBUqrGp5ich5gN5H1TwVqG4pq7r0DmwJtxJepepfvh6dfkXSJJrUJl1y
	 vdqQ1AZJLTBKjYff/aW3GKe89LCUz4WmUk0A1cgbjQ347Fa0hRPxl2EFEUR1mroJXPNOi
	 9iYf/DTFCrrBNwE01bcVq4d3LXcAAbGezK5gtwGFiZ4GeyjOlgm1XWdWJDoxDH1vXIc7L
	 gRJ9SC7VTfQKT7Q4nAKKgs0m6o4epNptqDClnjcseC59xma9LwkGMcTSL2NixrwZ//Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=1PAk0ISj3mGx/toMm7wM66/uD1re3laL9auDdLhK3eis/IRw1B8+etx3V79EI6ccaDZy
	 PvL45jvkhuE5jJI0RCwUtpEuOwBuR+jJov2GXwqKEwg1ftQnI+hA0ufYCzLYNQF70DSB0
	 JqGOtqbnE0Ro2XVm1CMWJbzhvYCT6RrUuMr9PMYr4ec41mzFG9x/MHADO9Qw2A/pw9YTI
	 EUWYsdllhcgIqpr/LMB6URe4J/01TU6ZuwqFwE9KNBHiug6TIVzjeRNcEMXu65ZcWQZyU
	 P7HtN5gfZjgfxCJX8FcfwfU62OrePA8sxQV+Fx5VO0dDaAYa8skDk15aGGRGIG8Lq1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAtNwpAy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F77606A31D;
	Tue, 15 Dec 2026 19:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAtNwpAy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03231F00936;
	Tue, 15 Dec 2026 19:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364595;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gAtNwpAyf9PbQl63OxsRBj+iXZ8lks3JduwakJF7HKuTVgzge8ugMA4ahkw/i1JQa
	 XVjgozYRyL9Y1OYrFGk1cRKj3ikrynMC17XrvP3yblK81qbW2PnBayxgB2BeEudjfx
	 JrfZ2HXXoI3r4NK0CNuPtO4uHx0jxo1Aj4OzFTogylggjAHrASdvznJIxGnEPFfgvN
	 gdBbhM9lZ5ITS2YX+c7baLUd/buz0ybky2HTn9//KS5Ycgu9Fmx6rMs8uoDkcRGTnY
	 Zlxi97NoSvEtgIooxDnmBZJ43MP/NAWj31JeqNkrP/UZbnGs2w/TB4CiicPJgtqQSS
	 nuwHcXpXIN05w==
From: netdev-bot+sinfo@kernel.org
To: Mohamed Khalfella <mkhalfella@purestorage.com>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Mark Bloch <mbloch@nvidia.com>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH] net/mlx5e: Hash aRFS-steered packets like RSS
Date: Tue, 15 Dec 2026 19:56:34 +0000
Message-ID: <179736459440.3294.6343997183327428299@kernel.org>
In-Reply-To: <20261215195256.4123856-1-mkhalfella@purestorage.com>
References: <20261215195256.4123856-1-mkhalfella@purestorage.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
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

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
