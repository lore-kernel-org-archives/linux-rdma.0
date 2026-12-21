Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847431;
	b=fVN0aU7d0IupjvBhRFafPYFEmCuuozZF1VvYMJrTt7axZi/gi/TFggvTHglutB5+3NDU
	 M3o3Q38hBzavrf42RRaXREM0vat2P0GNGbGzJJi9FmfB3FqN4XE+FhLUc57GPZcMIA1pT
	 U4peGoNdeYPFo/vpaZsXed26fzSGuHqMgFvPk6nE09LJq9av+C1SU9jgko1f1gLKMI5Jc
	 w58n1+0IRQ9pHaRPa0+o7nvK97XbpJ5RaNlNBUK28UQIo6bZgRpPYDNVK6DLiPE4EpPpZ
	 wQWcykUBJfKax4K0AyOXuypK3cSTPMb2WF8rBbB60j9xCUkRFtPyXU6lk+plbSt38qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=s5uiRvB2FUtYVg9vfl/T14jst+CADYsl3BuGbuFMiWPrFSeKFHLbq68vQZylMWa86ryU
	 gfVpQ9AJ6lHfDYC0dKHekFkh3kGKSTHPOFbLFrJlmSvpgQHB3sqEt9XOyR0qHBJkEn1Tv
	 E2D1U5AGf0dg4dgOBT+APxV+sHFRg55wC3o24ATZN7qYjNHdTnG9QBSV4m2+Rp7yvUPtY
	 7uko33BGOkT7BaYImDWqUYASBjJsiPCiSZuuLwn2sHx68qkNxolDXHLusH8o4gE2IZVQH
	 eSFQwIrnT1MWUqrH+arjiOG06fnldi3FM+rAsw+TgW5mRNLXeMzuI8z1yq5LqCLQSCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW4LSZom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5993E606A683;
	Mon, 21 Dec 2026 10:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW4LSZom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FC111F000D9;
	Mon, 21 Dec 2026 10:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847430;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iW4LSZomCaFTp3OdGFTuXb82/16kwhlcWjfn+U9sXZddsK2jVT4KSqj4J6sKC5eLH
	 pZv+JGRKjpSzsdzO3EZ0sbLGlrsNM2RSbbHz1sKD0nAsi6H/3S25PoBfDVZLHWddWy
	 fTgBalZOOSuF00P8GC/G8zbmTspVA/dibZnZBhWk/wgB5e/mK+OvcFGkKxahpMcf7l
	 e3lVIv/I2U8dF0G2KfG5La2WVS1n336u+hDyj04scEZTw6v1Sp6zU1PgBbuyZ0KDQZ
	 JMfFYyDIQfQoX5QADZ6Xl7hh1cEakxTn8FABciaLjswHPthhBOPVugw4NQeffc2R0J
	 2VG649iaATd3g==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
 Mark Bloch <mbloch@nvidia.com>, Or Har-Toov <ohartoov@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>,
 Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net] net/mlx5: LAG, flush the LAG workqueue before freeing
 a member's devcom
Date: Mon, 21 Dec 2026 10:03:49 +0000
Message-ID: <179784742960.382735.6367052490907008649@kernel.org>
In-Reply-To: <20261221100106.3190051-1-tariqt@nvidia.com>
References: <20261221100106.3190051-1-tariqt@nvidia.com>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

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
