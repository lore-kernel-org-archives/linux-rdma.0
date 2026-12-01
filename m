Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094007;
	b=mqExOSl9GDouzPSdSThx0lh6gO03zUQ9OmhCza+VoUUJO3JzPlKPU2mxKmTOTlMvvme2
	 rtfd00CFOIZbRsW/fGEZDsehfsTOsdt7z+Hjgz/hZEF5v4YFh413gDsUAIWIZT/lqn358
	 jwlISKlwTO+jyp/Tx4ruMUrUZB7/Dd6VkPC6QU9iN6auMoGPCDhDGCsKb44zpLJHTufA8
	 7q7YB2sdzJ5tiu2nQXs8VZheLhtn6YjtnNi4F6MDK0mbbK5rIHqmMfC1Ni3zvB4/hGqpM
	 PDzz44I5KwkTni5tAA0dxksR2wb9C0d+O1yvG1b7uwE5NAWiJn4s8xB/rdjn0BDd6Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HhKU5vPeS33AgFsG8UqpX/EnMzGvoPZaTtpVASzPeYw=;
	b=KXlUbJ3rD3L4mO1kXl+ap4MbB82NPtOkR/eGeaWs35gt6ACGNlD3q73q7lTlwBP6NHKE
	 /NxSRPky53EcEdj0E1iSNbRtPT2V3jIF6glmQKkr1oHRYgI/BNaOMnXaHXZOdTTnkRCR9
	 Aq2UQTrZEaz0fnNZ1OoR8Ts1JHhurMwFMSyq0m80G+nBybnMYQouF2ZroIKz/CLmYOoM/
	 e0PVR4L9X7WXcw4RdFF13iOMc/OfS5yjnQBY2p2PNjKuYGUIfpBelYIUqRB000gZkF3dB
	 lecxS3ysoUt2lUEWMnmJbdCN99IM8VzLEOCFxKTldICe59aXUK7ZSglPTHN4t+rgJrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV2s7NY7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C64606A333;
	Tue,  1 Dec 2026 03:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV2s7NY7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A1361F00893;
	Tue,  1 Dec 2026 03:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094007;
	bh=HhKU5vPeS33AgFsG8UqpX/EnMzGvoPZaTtpVASzPeYw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mV2s7NY7NG31/EUK2qU+kK7njBuntgc9X6Nu6U3iVicb6nvelxSgsAN14Hx2ZAw1R
	 6h3mdG2chJ1JoAHmKVy/Pj4SXJR0DPaB2FMnG1hB/Xudzlw4Cy65dpw2KjupXDmnXs
	 V9gWxmGnQ719q975kVmcUCMy/2ZpGrS7qqcFgVw4jtBOTIsIIkY6pKzTnFv5k27l8y
	 lbhGGgf3l2mBuDqSsM/LXAKb/D2zcxe8ERGQJlBUtrgnaDkcs3e9Z4PRDOUAQzH8ex
	 rg3iy7EctK+ieqywVg8Y/6KryXhispZLT8Q/PVvX8yPmYdIwwonJ25uwFTNzIPhEfH
	 QXF0tt9dgSIuA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5D32F38068C0;
	Tue,  1 Dec 2026 03:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net] net: mlx4_en: report the actual RX classification
 rule
 count
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609400624.4152033.16892085017497109205.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:00:06 +0000
References: <20261121001414.724236-1-ralerrdirsardx@gmail.com>
In-Reply-To: <20261121001414.724236-1-ralerrdirsardx@gmail.com>
To: raaller <ralerrdirsardx@gmail.com>
Cc: netdev@vger.kernel.org, tariqt@nvidia.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-rdma@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 21 Nov 2026 03:14:14 +0300 you wrote:
> mlx4_en_get_rxnfc() treats the input rule_cnt as the number of
> rules it needs to find for ETHTOOL_GRXCLSRLALL.
> 
> With room for four locations and only one rule installed, the
> ioctl succeeds with rule_cnt still set to four and three extra
> zero entries. When the buffer has too few slots, the ioctl
> succeeds with an incomplete list.
> 
> [...]

Here is the summary with links:
  - [net] net: mlx4_en: report the actual RX classification rule count
    https://git.kernel.org/netdev/net/c/fcf40733391f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


