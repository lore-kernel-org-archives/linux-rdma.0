Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295218;
	b=uTipk5caK6kjDM54QJPn1Ei9dqqOQ5L4DOzENzFNxA7jH/POQXe/hrVHm/3xOqTmj1G5
	 UzNlf6qyAIsPCnmM5d9thInZqB2W5lWQ42AsVMA2EklYKwQiHqloUSoBWJgKHlRA5QGFf
	 Qf7mHqD1ZgC4FR3ynsTmLABQQJMcRNXqTInGCm0pD7186ECaWRDySstJFbjaRnCHBcEDn
	 JWLuEwj+6MqkoHyXhGwfj64NLAVUg44IZrmNgvaoAc0owSjVtGZE+pEfTNS7A6XOmT9lj
	 Y0YJSXMmdXpBVvsjQ/Im1YFyz4uCAGg9/O6fNteLS12qm3IyyknfmriIIu90BRFaRPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295218;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=UBUeo+lFDcoWfrZdmHFI8t09p4D4lnRIy9vz0SpXl2I=;
	b=e7206LMDWv/YrlzsPvRzVGPPToJiIE8aaK9L/ufmx3TcolhtV5xe10K2JU+/Rih2vp6N
	 7IydARfDVwxe+xehMjJRtUklvfCD4sxf9ZDvalyAhkFZ8TUN3zMZZ8H8pW92Pk7EbO+vg
	 u1amqWzZkCUPkwYzPdbstD+nY9okaGTySGlVkYEstyHnpznP7gqAf1IJW32Qiemo9VLHe
	 H55PTPoWY421j8SnOcH32cbe37/umtVaGJtPmLHMcxWGNAK7QetHyLwdAa+qQHyc4RCFc
	 TWlhS7UTU9kL8YJllGGf8ip+3RSoAKQXZzg34QyALuTVw4KuFXS7HbEERfWyFznxXxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzNea3XH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04F4606A33E;
	Tue, 15 Dec 2026 00:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzNea3XH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22291F01565;
	Tue, 15 Dec 2026 00:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295217;
	bh=UBUeo+lFDcoWfrZdmHFI8t09p4D4lnRIy9vz0SpXl2I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KzNea3XHykCcNVEBKrEJcEF7gQk3Px0pxvIMJXPpFHWoL+CFBPDY5DIsJWAqZrgWP
	 dPs+4p8fCSd4aQNw7Ml/7huylkTfaaG9G7H2v8tcbufoPELYOSpJJvEZWTiojE9gdX
	 Wf7LovhjG0GELJNg4RDk4Qfbnzqo2sLNGX9M06HGHh7z87rNXEiE2irCUz5Yu3/eXw
	 IU9nFtB7x0tW9rR1v7WyzzQAfCRrdi579q81TvvarmVUlbDR15rmJXZSkVtVyp/uhn
	 ss9ZP+PviSyZpH93WnEUgtOOTHNRAsZ5aQ9leESpN7FS+5bw/vOAiv5Zv5VXD0L1qd
	 HBwzfqnY4N+Vw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B873805DAD;
	Tue, 15 Dec 2026 00:40:17 +0000 (UTC)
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
Subject: Re: [PATCH net V2 0/2] net/mlx5e: Fixes for the UMR posting of
 striding
 RQs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729521614.3760603.12908945998583765116.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 00:40:16 +0000
References: <20261209191908.2204440-1-tariqt@nvidia.com>
In-Reply-To: <20261209191908.2204440-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, alice.kernel@fastmail.im, cratiu@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, dengjiabin2023@gmail.com,
 leon@kernel.org, linux-rdma@vger.kernel.org, mbloch@nvidia.com,
 saeedm@mellanox.com, saeedm@nvidia.com, tariqt@mellanox.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 9 Dec 2026 21:19:06 +0200 you wrote:
> Hi,
> 
> This series has two fixes for the refill of a striding RQ, which posts
> a UMR WQE on the ICOSQ for every RX WQE.
> 
> Patch 1 fixes the size of the ICOSQ. UMR posting does not check for
> room, so the ICOSQ must fit the UMR WQEs of the whole RQ and of the XSK
> RQ, with the NOPs that pad them at page boundaries. The estimate of
> that padding mixes WQEBBs and bytes, and comes out as no padding at
> all.
> 
> [...]

Here is the summary with links:
  - [net,V2,1/2] net/mlx5e: Fix the UMR padding estimate in the ICOSQ size
    https://git.kernel.org/netdev/net-next/c/41cb8d47216c
  - [net,V2,2/2] net/mlx5e: Fix the missing WQE count of large striding RQs
    https://git.kernel.org/netdev/net-next/c/e640e590f05c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


