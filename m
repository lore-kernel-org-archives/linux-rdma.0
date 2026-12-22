Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981008;
	b=5ONhdIy/AizvpH91RNkSDPpFv/aqzbllCEHpSA+j7ZdAAlFksjFMIzI8QUgKWCzoTzcg
	 I1UImAw8aXsjl/hdD8NW0O4AeC9elekKmCHqsI68a68sMyCDfye7D42Vyr/WHrLFJr6cW
	 Ylr818Wudy6e7LfttjNl8FxHGmYBcNHXj0uRzekeCmM9tU5ZWTi18Heaoxjs9jQIMUvjl
	 hzis81W4HQNn5YVclr2u+PijZ5NjMY2qarejFTMSyjvDst6sTE742EwPfsyMuliLBSNfT
	 zI3u5ldBrFidLLKBWfn2Jk5FMVfC0PpoWtftuGPtg/L/bxTWhmnHTpSCFDfE/sGvUwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=bOfNEnwbw/HzBPx6Jd2ROyKuD7IBGvZ81G/ebOAJkMA=;
	b=OlqW4259y6pgKK8NGxp97wZmfXuQSeJ6No8pO5gAuZEiZvbTOK9q7vjBxSf3GoFACTUi
	 dk2+fT6M8a6HEwHRrNP/8xWj2gjioIO2desuOOor48jH0NWEiTdCUnG4E8lGe4vDWqPAa
	 sVdK8TRsIqwhpb+SdIOpygSXfl4zaMD1lMhiW9pjoNnGeQjsvyMWW3O7+ix0abZlNq22u
	 0dGuGHBqhCSCFI9k/6jiqrOQKlIz5udUP6k9lmuKx75xSzwZlt2weC0DOI7xXYRSAIB75
	 u4RonumxSCvDNuNq60nbFCHOMBUI0JtlwlXE+gKZWS3LEVzix6E4j2UhXx4OyOgo0sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RakKfJsm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A59606A31A;
	Tue, 22 Dec 2026 23:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RakKfJsm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7940A1F000D9;
	Tue, 22 Dec 2026 23:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981008;
	bh=bOfNEnwbw/HzBPx6Jd2ROyKuD7IBGvZ81G/ebOAJkMA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RakKfJsmCchOmtQcOna36TfQYXWxOl06sdp+gK7ArW2KF9Ruif9HGbh8Z566q9Q47
	 DJwKcTs4NAt3TCiCWIUHVyrGKi5xHJqqBzV8mHtreryq9rqyAg3PwFLthXDHBMgDMl
	 f0B06ku8cEQfuTDlClJYuMh9xqufplQDfa3NIEukPct8b3OjRudHXsDqZGAzlXP/J2
	 +ebtxMFgZoO2jdyvJ0S6d0/8hhPAiYZnsYB10vYTtQuhqNYv0V6j+6B0zty9Hqa5Oq
	 B//7xdKz0Tt+rf+LDaZM8aPJ+GgubN7glcOr6AByIPifBLycu8ivgCfOJtnPDJ4a2s
	 s5lHrezYfm2eA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FD433808236;
	Tue, 22 Dec 2026 23:10:08 +0000 (UTC)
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
Subject: Re: [PATCH net RESEND 0/3] net/mlx5e: IPoIB, fix PKEY child
 channel_stats handling on rx
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798100725.1335774.13188999476522386355.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:10:07 +0000
References: <cover.1797345886.git.eaujames@ddn.com>
In-Reply-To: <cover.1797345886.git.eaujames@ddn.com>
To: Etienne AUJAMES <eaujames@ddn.com>
Cc: tariqt@nvidia.com, saeedm@nvidia.com, leon@kernel.org,
 dtatulea@nvidia.com, mbloch@nvidia.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, feliu@nvidia.com, davem@davemloft.net,
 guillaume.courrier@cea.fr, jean-francois.lassignardie@bull.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 16:16:13 +0100 you wrote:
> A PKEY child receives on the parent's channels. mlx5i_complete_rx_cqe()
> accounts child packets in the child's channel_stats[], indexed by the
> parent's rq->ix. Those entries are allocated by mlx5e_open_channels(), but
> mlx5i_pkey_open() adds the underlay QPN steering rule before calling it, so
> the parent's NAPI can hit a NULL channel_stats[] on the child.
> 
> Hit in production with MOFED 24.10:
> 
> [...]

Here is the summary with links:
  - [net,RESEND,1/3] net/mlx5e: IPoIB, add the PKEY child underlay QPN rule after opening channels
    https://git.kernel.org/netdev/net/c/e3f50b1d538e
  - [net,RESEND,2/3] net/mlx5e: IPoIB, compare real rx queues when creating a PKEY child
    https://git.kernel.org/netdev/net/c/6e47bc68e8d3
  - [net,RESEND,3/3] net/mlx5e: IPoIB, open PKEY child with max_nch channels
    https://git.kernel.org/netdev/net/c/3e3dce3e3968

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


