Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813406;
	b=OmMRxdIheUrzjlXIheSW0zwNj+0XYyvUmvDY+yfQBChzB/yuHqa0FVM4BxJFJHjXhtxF
	 fHoFmY177mD0MDy9QLEfpCSFJhoIXqlt0xjHQy+xSq8NR//PsZ5fZ+NyA8CteabKgTd2s
	 cGH5s2zLbRMrCA4GYV/jLOE2LeNZAfQ4HaE7ID2NGtyvMrYNzUNmOHOTxeK8GPpfONaCR
	 NBRvL+MJ7BCFBo8CHtGb9fxlnOsYrgdEFojzoA/lOVQ6pI1dZ+GVCboZ7DQP8fcyTJ4jI
	 IjnGDhPaJuawgPxTwxC9mi8NBbEvhKzb29K2n2xBYd8JQq+jOKJdwU20pdn22divu8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Ek9f6xHo1a87lb5wTsfFzxeb72uLaJ6tRSt8doB70ww=;
	b=EvnW9FLDoiGdS+Kw7yg9slUVxOXXoSNq+0YcxppZ+SwwWSgb5v8erCS+GE7UoiYJlY03
	 2qMpmXwv8Ub+1IHLEk1C+1Ai+S2sQGfwShbchH/pr9/EFdW52A3MJU0/Mlzq9eFCGeHYm
	 n55bCNCYznXILWnL9aPCNjvVG0+oO2zHPOGfYU328BR6mud8u3BEGF/JhceN0aqFidWA0
	 FklP3/oFCgntRg9mIexOb4cvr+oZ+tbcnaXTR6BcBs29d9lmhRCnBv3uzkIJ+qyk9IcCL
	 tywSumOCy5fSikkg06KmsPmQsZkOJCWPNl63OpEL4DbLrtrlACyhuymVrk/dWWhq5Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZJw6aCX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB158606A31D;
	Wed,  9 Dec 2026 10:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZJw6aCX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36481F00A04;
	Wed,  9 Dec 2026 10:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813405;
	bh=Ek9f6xHo1a87lb5wTsfFzxeb72uLaJ6tRSt8doB70ww=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LZJw6aCXM15vGSkAxkuXhAhtV54xbgjFk2KvhzIkePhwf+Gtx8N1L1o+0AlVCKTI7
	 y1CG0H6u3N6KgTcm8dnS/Z897LPln94nJf3TaX3fCjif+IB4Tj8rrO69T/3KC0Hhr2
	 k6DKcLXPsBSkaUAIY11SL21dReXlWXrbwQTei3/20Bc/yQZEJQI395lzFRJHxpwelK
	 wNhPcZmU7bnuYWDswgYrbK7pHUSE5Qn4P28W3pEPvIghdNv1MThLHFTS8iPzu2Bafq
	 M4OC1CAHOj9qomoX48OqEdMfrw7PYRK+wDOtOuuAh9UqfK535Rhd49LOfRW8r6jbkG
	 zX/VTeiW6TFuA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C2B3808236;
	Wed,  9 Dec 2026 10:50:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/rds: wake the shutdown waiter after returning
 the
 FRWR slot
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179681340441.1795653.2851676938491208150.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 10:50:04 +0000
References: <20261202172415.2785749-1-zhenwenliang@google.com>
In-Reply-To: <20261202172415.2785749-1-zhenwenliang@google.com>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 17:24:15 +0000 you wrote:
> rds_ib_conn_path_shutdown() waits until, among other things,
> i_fastreg_inuse_count is 0 and i_fastreg_wrs is back at
> RDS_IB_DEFAULT_FR_WR. rds_transition_frwr_state() wakes it when it drops
> i_fastreg_inuse_count, but every caller still holds an i_fastreg_wrs slot
> at that point and returns it later without a wake-up. A waiter that
> rechecks in between goes back to sleep, and shutdown waits for its 1 s
> timeout on any architecture.
> 
> [...]

Here is the summary with links:
  - [net,v2] net/rds: wake the shutdown waiter after returning the FRWR slot
    https://git.kernel.org/netdev/net-next/c/f2834d945916

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


