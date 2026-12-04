Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388008;
	b=KxmNYkazUbQjxMiYkXsGHbPEBosdWDYae4/sZrfVdNLxbr1uwOcLPVhJtyNxRQ51W/p5
	 sIr6itXCN5PJolMN41len751TnA4cyTSQFKPcq4iWQqSsooLk7V6GBdFs69GqhaFppT7g
	 4FDj/9V6GzfASrXC2+UFzhug02/ghK4lUQveHMiWWhSOhhGT5Ce6+xge2gPSX4dBBHYNY
	 8NZ46n1wT4Y2pXWD2GQqRwf/9DisD9c2fBSBQQz7NNkDHeBBBs0ysMXb4/9bMRnITozRb
	 McotEBSlpzm1CMeldPEVzDsWZbaxOwMUua7HgrQbVM7yyQWXccwAi+uscVXoL2VmDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0cVxiHY2GRxjeLq0s8b7T7NbVIA0EIvbsWoYMuf9Nws=;
	b=BphihxiAuZ8ghsDpdUj8qoJhfK8fN0FdeZ8W1k/negSNl57Iq1BcMU30sQcrjRTq5Wyp
	 hYcJTRldyUra4lEhb0VcuNgg4PG417ewKTG8ypFRXiGX5eTaXzRkG16g8MYn44FycYuNN
	 ZSdcNHn5CmFUVe1olltns77P4Qal+pUDkte0ff0IBmDFKATGS0h+0GCXvhXm92E32gJuD
	 3RCl5OARriUzvA8Dr6NORCVCZ4NQmUyYDcNXDVCrLbOHR36Weh10G9rS+LKq/GwP6FBXw
	 aNavrx5ZjGrxx3KNfTZ88alkLlmBje82bGLHiU6TLyUZ7KkQ1x+gsXgWsQMBxDFB4qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOUpbAGt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FF4606A32C;
	Fri,  4 Dec 2026 12:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOUpbAGt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD71D1F00931;
	Fri,  4 Dec 2026 12:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388007;
	bh=0cVxiHY2GRxjeLq0s8b7T7NbVIA0EIvbsWoYMuf9Nws=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AOUpbAGtkIqoXTDbinq9h7TbyxlVXMZhmPf8VdlWMZhcvrIn98FrIm/lzznauf2uF
	 +MAHRY7e+GOZkperqr4c2vkLpmnqyevF9HB9Zsq1fFvQrQecugfcH8Nwbs5+s25BPi
	 mDR+w/4j2E95bG1/vWqJt8fKcMBbirO+ze3E+bWFEEvL+ONT4kO1WLEKnKEpaFJv0a
	 ckHMPQjMBDckbTgqMyFBfc6h1HIU9v3M6LYWN3KCb0Ulbwu28pP3U/vFSh728MEP1w
	 JqFTPGw0TjdQTWgQOC0U50Jf+NHSMUk/TvmwBBi/8M8L9aQ88/kPjvqWIMkNwiIVwb
	 H4OyJudu2WsdQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CF23808236;
	Fri,  4 Dec 2026 12:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net 00/10] net/mlx5e: Fix IPsec SA races and neighbour
 handling
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179638800665.1099524.17683944843443521914.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 12:40:06 +0000
References: <20261126215614.792598-1-tariqt@nvidia.com>
In-Reply-To: <20261126215614.792598-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, parri.andrea@gmail.com, borisp@nvidia.com,
 cratiu@nvidia.com, eedmunds@nvidia.com, gal@nvidia.com, jmassar@nvidia.com,
 jianbol@nvidia.com, kuniyu@google.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, phaddad@nvidia.com,
 raeds@nvidia.com, saeedm@nvidia.com, horms@kernel.org,
 sridhar.samudrala@intel.com, steffen.klassert@secunet.com

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 26 Nov 2026 23:56:04 +0200 you wrote:
> Hi,
> 
> This series by Jianbo fixes a number of bugs related to IPsec, neighbour
> handling and hardware event work.
> 
> These bugs were found by Sashiko, code inspection, code development and
> a field report, and tested on ConnectX-7 with a reproducer where the
> bug can be triggered.
> 
> [...]

Here is the summary with links:
  - [net,01/10] net/mlx5e: Initialize IPsec XArrays with XA_FLAGS_LOCK_BH
    https://git.kernel.org/netdev/net/c/d06c5e6489ec
  - [net,02/10] net/mlx5e: Stop counting packets dropped by IPsec RX SA rules
    https://git.kernel.org/netdev/net/c/e0fc6ed75003
  - [net,03/10] net/mlx5e: Fix IPsec SA modify/stats update race
    https://git.kernel.org/netdev/net/c/c850df54aa7e
  - [net,04/10] net/mlx5e: Drain pending hardware event work before freeing IPsec SA
    https://git.kernel.org/netdev/net/c/c9852b827150
  - [net,05/10] net/mlx5e: Drop IPsec tunnel traffic if the neigh cannot be created
    https://git.kernel.org/netdev/net/c/a4ccafbcbdd6
  - [net,06/10] net/mlx5e: Fix IPv6 neighbour fallback for IPsec tunnels
    https://git.kernel.org/netdev/net/c/f4cc60667387
  - [net,07/10] net/mlx5e: Copy back only replay_esn after an IPsec ESN update
    https://git.kernel.org/netdev/net/c/3af1d1597021
  - [net,08/10] net/mlx5e: Validate neighbour events before updating IPsec SAs
    https://git.kernel.org/netdev/net/c/a8625425d1ae
  - [net,09/10] net/mlx5e: Serialize IPsec netevent MAC snapshots
    https://git.kernel.org/netdev/net/c/1a36bca2c826
  - [net,10/10] net/mlx5e: Create IPsec flow counters once per SA
    https://git.kernel.org/netdev/net/c/570fa491b109

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


