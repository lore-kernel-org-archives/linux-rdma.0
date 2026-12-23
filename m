Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985820;
	b=5gyRGWcd37kj2T2gYfVBMw6ex2mjv1n0DG1Gj0TFqCxtDy24HeKYixeDYiNw/jJeoUAH
	 RB2mvCkvH+6kOkkVy4cF8kInzrW0yaG+ycCE/GzX7y4MeOjEfkDhwDNJl/t8DJplBiCQh
	 aDzrjnPgTAmnuz5iq9hjv0JED/XfkhM8pijPkk2fSISPO1R2OgObGLlmj7xhOSzozpZPd
	 5RANdOgTpqlmHleVjRVsJ2+4U5aeg67F9Ma5dEEMApraujzsyO6xXMF4NqcFRHRHzzWq5
	 4P8BJNh1ZN7x/WsiO/Hros4PwOzVK3HoNV/z5KzWwBgIyg5Lm/yQbBBtmB25HQeFF4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985820;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=WOhKrgE4iUxo6d1LYUWmg/GwCQYjeJDrpu3piABuodY=;
	b=A9MPB4AJtZ+AuuGkf581pUOTNe6Kp2FdZh9Trtlj8UmHeLi4Oo4Uax9epdmHwFqOxcud
	 G7b+ffvPsvJp4izax/wReXASyepv8S7yicSnnCC+XpLjTLSahsvMJ080dE4uM/8dLX/Yk
	 hbONlH3A9LMoR0tlJ+BfP9W40Yb5lysEgTj3MKhjLKdJvuRKGocbCiyVU3aNtfiVfKGU0
	 dmIUyVUONrJfPnIDQy6qE8qBwuVWDO99Xne9MEQY81g7vyXba4r8F/nVVt7SwdJQ0IkdC
	 wUUBnU5qTu48y/HwlAMZuDT3fUD5jUDuabP+wBGnKXCg3f4nFR6bDZVSI3cyaHiwLAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0kfT2n9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9862606A33D;
	Wed, 23 Dec 2026 00:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0kfT2n9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78CDC1F000D9;
	Wed, 23 Dec 2026 00:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985819;
	bh=WOhKrgE4iUxo6d1LYUWmg/GwCQYjeJDrpu3piABuodY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=B0kfT2n9mxb9ZtesrHd+08iqPDjs3J6/TvbK3C7sHUdGtrlUi7tVkvUzJ3CALNiL3
	 +IpYjTC/kvrt4iI9ZOjk6eCxFkrQT26ivTIncwIp0Ysdx1/W+Q/dEoki+Yile5PUhY
	 OyYdZoK97+GXLIVFlyc9YtBxy8L245HKhx9o4+PZbztMW3hFaQhKEgpETM61RGPB02
	 p11jUj9ABpu1gaFoyAG0810DQc09p1kUlqtBfjpKR4she31sIYzIZcCKtNLU5xCqPy
	 OYYDoc/lkOLSjIGUb/S+1GQcUnvGeZynJT89kG/1zvKJsDKdhep2XDhSsgAuYwsIMo
	 D55i/3Z1wetPQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB523808236;
	Wed, 23 Dec 2026 00:30:19 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net/mlx5e: XSK,
 Set the pool RXQ info when the RQ is activated
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798581800.1371170.14524138992842961398.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:30:18 +0000
References: <20261221100252.3190641-1-tariqt@nvidia.com>
In-Reply-To: <20261221100252.3190641-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, ast@kernel.org, alice.kernel@fastmail.im,
 bjorn@kernel.org, bpf@vger.kernel.org, cratiu@nvidia.com,
 daniel@iogearbox.net, dtatulea@nvidia.com, gal@nvidia.com, hawk@kernel.org,
 john.fastabend@gmail.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, noren@nvidia.com, saeedm@nvidia.com, sdf@fomichev.me

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 12:02:52 +0200 you wrote:
> The XSK RQ points the buffers of its pool to its xdp_rxq_info when it
> is created. On a channels switch, the new channels are created while
> the old ones still run, so the pool is pointed to the new RQ while the
> old RQ still receives on it. If the switch then fails, the new
> channels are closed and freed, and the old RQ goes on receiving into
> buffers whose rxq points to freed memory.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: XSK, Set the pool RXQ info when the RQ is activated
    https://git.kernel.org/netdev/net/c/acff76c90da9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


