Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291407;
	b=FdfpOq314HuIiVPIJPzV5MvR7lv6RA5fm7AW+ZP5FsrrSAOoZoXzmrNMn/Sp3jYPssGk
	 ciMJsZje2+2SxgdFwgJbl6SiCxBVvqw0lTcXnIYgwp0kmWKgUi/W9NJS8+xwElfQySeln
	 pgpsBgdBWuKCUI4RwcNWK2wRsPkNTlkGIRHWORBKyUYTOBgu5I7tosCYYhZHlay9MkVKB
	 0btOAsydt/LeOOT9zt3eNhCgk1EtGYp780LFFIkHebyOFLXSSbsCcF+oEtsFHvypm7wyQ
	 yq0W6Yqh4slc53wwCn8kTw9LUKZ9PsExyYIX2RwNRt29aBgtjx6r2gXNmRQXqknZhXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=kmKsdzJBG+pOaVUlUeVirrVl+8lkIS3xDC4jl4Xt8UM=;
	b=gmpwc/tehh4hoQxqhnGld3OwiAhlZvjKrRSVuXgYh4PMjKIZEGlzcJ/qDZIjYE4kz2O4
	 ZtQ5yUpxme6J3AW0jUUhaDQG8XY1wv496PQtsWf1KIYAMFR00O/6LhZVDCFFAjZ2QINmT
	 TJiKuQWeJrRb8zFQ2M7Lfbg1dPayv8SaRltgfQoQPgenHiLE3xw4h/8GaID6B9nh8GaJl
	 UBylSf3M8APIAthkc6k1z7EwWwiC2DR+b0XSB8dn9tVU9J8hSnT6qJjZKaie+GT+jQHAf
	 97Mg6Jx5D4fnsSQkYl1+LV7wbwec5F31UUBInQ8RIIBH3+YFpy85ONaPkF6mw2ZGJHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK0jfkz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19769606A333;
	Thu,  3 Dec 2026 09:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK0jfkz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76D21F000C1;
	Thu,  3 Dec 2026 09:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291406;
	bh=kmKsdzJBG+pOaVUlUeVirrVl+8lkIS3xDC4jl4Xt8UM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DK0jfkz+liCLBWWc3gHnWbOXBsLPK/U4e587vk/nM23U+BsqOUHpjTfI+FFo00V4F
	 pbbegP6fdSLac3XQshrUb+CFxV1WoIEMcPyt1XJJOCr4+lO5AXhMjfYy9dSsCWdsq5
	 YVwkWwWGNuVNhyxbssyGEc9UfojsHRiljAJAObk26i7/tc9EjxufXlcSPnIFVdEnF8
	 E5+m37Y8Syev2lMHhgS79/PZ6MNI6NVyxl2FlokHf8HewpFMXNOSTysjk9AU4WvSki
	 LximQpS4UtR7d/jIL7VWmkbmCD12wb1b2IAwG7uS/kWMXlRBvgLVrIJUv3N5XhZNCV
	 o424g/ncO62+g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE9093808236;
	Thu,  3 Dec 2026 09:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: psp: Fix stack info leak in PSP device
 stats
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179629140550.2490293.10096028379445531147.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 09:50:05 +0000
References: <20261126211115.767481-1-tariqt@nvidia.com>
In-Reply-To: <20261126211115.767481-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, aleksandr.loktionov@intel.com, borisp@nvidia.com,
 cratiu@nvidia.com, daniel.zahka@gmail.com, dtatulea@nvidia.com,
 gal@nvidia.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, raeds@nvidia.com, rrameshbabu@nvidia.com,
 saeedm@nvidia.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 26 Nov 2026 23:11:15 +0200 you wrote:
> mlx5e_psp_get_stats() reads the PSP flow counters into an uninitialized
> on-stack struct. mlx5e_accel_psp_fs_get_stats_fill() ignores the
> mlx5_fc_query() return value, and a failed query, e.g. -ENOLINK when the
> device is in internal error state, leaves the counter fields unset. The
> uninitialized stack values are then reported to user space through the
> PSP get-stats netlink command.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: psp: Fix stack info leak in PSP device stats
    https://git.kernel.org/netdev/net-next/c/f996d0d8ae18

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


