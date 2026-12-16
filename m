Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389410;
	b=5WBiGRynqA7jr7F4WbJBYamjpMORF5KF4m4vko3ooYT+DaGhLPTCz1uebrn3qctlf16U
	 V0esYon6AjK+5D1avx26eP/jBp4rFfLVko1hCralnz+hpiuyL2oSf1Hwulu6cyChX1UVH
	 2qq2jmJNip8Ip22CVEBro306wmroujXyXM4axRhfe93KBUOoOzLwOapkY67Ex99DPWAsb
	 eze+W7Iusp6X4NefjqnLtJHPa8AHkQNNoKK2nMTpJQmCyXSWuV7Kg61y3nvJnbSFnx0H8
	 tIhbI2v5/Z5AGt4sTGQ9yFWkam0vVw51KPIdKzo9mdWPQp8gNKYoUZPWo25PGsGn4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+SW6Ejkh9xp3u8/Fa6nOAVk2kXKJXzBKw9sWh6K74VA=;
	b=Leges7gPOrRH7Eb6hlfrAWXEcZwgTU1SgJXT3ytA/1jvrnllUvVeuEQpDKiZ41xTVoM6
	 NcSpNTTt9AbPqAyaodbNcaWJu+6+utVU6UR0Y1z6Ia+cnnGLye7Zfn6eR3DXDSz8d8Nfw
	 FNX5q73ATf+vQXnYIxHbW95sPYb977iJquKiEsJBG7MKs++idVRESEG0TrNJzt1RWDTB2
	 wER3oSIDnqFMFgYJJyAmVjmq5waqNv05nJuYgVmV0i5jiBmfYpguV2wjseOCLW0jl1EBT
	 hkZoD2Gv6UcT3EseAxR8oDyQHQ/qTXMnoVQT/6uPPt0eGRzwubzJ7qW3tPraXE72dQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Df/zD9IQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C008B606A33E;
	Wed, 16 Dec 2026 02:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Df/zD9IQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D991F01568;
	Wed, 16 Dec 2026 02:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389410;
	bh=+SW6Ejkh9xp3u8/Fa6nOAVk2kXKJXzBKw9sWh6K74VA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Df/zD9IQUIg+fgAakZhLb0RlaO8ut9oclSr52D4lQ1XNoscfVpE4niYyhpZFsUX2Z
	 6vt0NRnQ/wQ2K3bKI7awOFarJfdTmWdE+cuon/ibY2SU2JL+vEbB8wywTfy9ZcPG1a
	 urey89hAdxa/Fr1J/itYaLf3quIUZw8pQWBtmdbuI3TqzxzNDk2KBEBUOIyC/pb1Vo
	 L6UsKMrF78cjCT+Yi2LaNkMUQsbS8tfltBwQYt7+O933CDgmNwEunEdk7K4+bulZLT
	 YyellZ34NhFcoA6rOzcHZ7OudxiVRj8jVD4weCea14Zi63PVonNN4pj1oGO/G4kwhi
	 iWyaeyS+KMpKw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59989392ED3E;
	Wed, 16 Dec 2026 02:50:10 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net/smc: deregister the MR when SG mapping fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179738940914.815513.3910995293194445275.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 02:50:09 +0000
References: <20261209-smc-mr-v3-1-4247938e81eb@gmail.com>
In-Reply-To: <20261209-smc-mr-v3-1-4247938e81eb@gmail.com>
To: Suyuan Wang <shyckless@gmail.com>
Cc: dust.li@linux.alibaba.com, mjambigi@linux.ibm.com, sidraya@linux.ibm.com,
 alibuda@linux.alibaba.com, linux-s390@vger.kernel.org,
 tonylu@linux.alibaba.com, pabeni@redhat.com, kuba@kernel.org,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 willemb@google.com, vulab@iscas.ac.cn, edumazet@kernel.org, horms@kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 09 Dec 2026 15:23:56 +0000 you wrote:
> From: Wentao Liang <vulab@iscas.ac.cn>
> 
> When smc_ib_map_mr_sg() maps fewer entries than the SG table holds,
> smc_ib_get_memory_region() returns -EINVAL with the memory region
> still allocated and its pointer left in buf_slot->mr[link_idx].
> The caller only undoes the DMA mapping and frees the SG table, and
> because buf_desc->is_map_ib[] is set only after this function
> succeeds, smcr_buf_unmap_link() later skips the buffer.  Both the
> MR and the pd->usecnt reference taken by ib_alloc_mr() are lost.
> 
> [...]

Here is the summary with links:
  - [net,v3] net/smc: deregister the MR when SG mapping fails
    https://git.kernel.org/netdev/net-next/c/78892b0723d1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


