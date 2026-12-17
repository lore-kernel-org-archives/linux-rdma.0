Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528015;
	b=xu9RCG6Ve6gDmSy+U2HbNcNrY0clLtx85XAyr7Czmpjz1LRsyiMv5JVKxSCnQ7Lc/c6f
	 PjJfw2UJCDU9QMX9tnBbJ/RL6qdgPPfOL4tomanaSJFJkOXwEQpQgZpaIbQdZIIe3+LQR
	 s8r93JfAyc4FiUra7Ve/X9lWBDY3sckf2wxmdbe1FIX6f6uEsailsrCXd/5sxG8KgQkLA
	 5GlCgSpPgB10BM55ox2kqcCIgygz2cI5t9fk6KwNDBlCAb+jbWvDulCjgvayESqQB/p2O
	 G63U+BkCPI9/cF0Y1WqjCYWQhwnUyLgCi7U8V5Flj8+aN8cRNpwnhCuHjOhJ5gW04mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=ianiLk1LG7N2Jxjo+9kTG8XyMsOdfLdnt7ZcsrVIQ4uSoj6OQXlRJGGX54t3s6soU5x/
	 /a6lJrDpY0dPK7r7aPnO1L+SuYkosnfBmSQHBiRT0+2yhWRaEVjBWvDQIx/7kk6sgbqD4
	 fE+tRURYEwfWDsS2+vXK7DJ6L3rEgerNYs1jh5zANCL1wnYMspK6lsBX6Az/ujWrr3vH9
	 xTAzYvnj7SLxM3f2njyraxLNIlQmZkiCqLMbI/dh/vp/0k3GcuA3OpxtGNoAtsCmn1cFz
	 iWMwFDH5eXyAbi3L5i+aFAHslCRLRcC4w22eMrXiymz2k0iDXRUTw5EQQIkktegja+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4FzDdTp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F26606A32F;
	Thu, 17 Dec 2026 17:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4FzDdTp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13EC11F000D9;
	Thu, 17 Dec 2026 17:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528014;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C4FzDdTpp/dt9tZ/KBDhPTXAtyD808xzbrJyFhjXKRGyOAHTAIIZRfQqwJnHmYnKF
	 sHh8fISi50Wwu495EYABMtLLIKeNDmZcnFOFFYg/yxW1b68aEVpi3G4xxdGGbmyj4E
	 0adwdMSAO5oD20P/AgHGQl17M81JRG56eo1VUba1tocOfJ3k27S39NWegOIFd4oVOV
	 4R1jEcNnOYFG5mp5hvONkmmhk2r/cS0O6R7NSNTOwykMQAclRZwXC1l4JierBrKJjK
	 4OEW8wcda4cCnKIPTydVnDzQg9S3ofJB4Yf3VP9DleP0/SVtpZFFvTY90k0ff2KeS3
	 8QeC6knk7aWMA==
From: netdev-bot+sinfo@kernel.org
To: Phronus <3036798239@qq.com>
Cc: netdev <netdev@vger.kernel.org>,
 "willemdebruijn.kernel" <willemdebruijn.kernel@gmail.com>,
 jasowangio <jasowangio@gmail.com>, andrew+netdev <andrew+netdev@lunn.ch>,
 davem <davem@davemloft.net>, edumazet <edumazet@kernel.org>,
 kuba <kuba@kernel.org>, pabeni <pabeni@redhat.com>, jgg <jgg@ziepe.ca>,
 leon <leon@kernel.org>, linux-rdma <linux-rdma@vger.kernel.org>
Subject: Re: [PATCH net] tun: reject ARPHRD_INFINIBAND in TUNSETLINK
Date: Thu, 17 Dec 2026 17:20:13 +0000
Message-ID: <179752801354.3303.4164013324666580150@kernel.org>
In-Reply-To: <tencent_EB9E40BE5760B835F40FE3B864216C91C40A@qq.com>
References: <tencent_EB9E40BE5760B835F40FE3B864216C91C40A@qq.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
