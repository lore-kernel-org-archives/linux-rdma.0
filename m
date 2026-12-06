Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796547372;
	b=h7rbkYqPr5dvIfIj40/7Kp9f1M0WeoHn8lw/GvBh1tuJSTVfuZ6ja5xRcBGiJ2CuKzeI
	 4fr/YLAf8WbpzDfEoS4kJljmdQieRARFMwwTVLf+gy7LR5ozyr8k60/PVkHlYeKYBCIOT
	 SVPV0Ce1EPPmpXaDBCrxbyA8LXJpHXplwzJvzepKlljP/+yyDYw2KVypay4MiIFU3R3TL
	 omtnpSetkbzmlycVwXsZCBQYg9D/aAgCCBDUEp7f96nZqLjP4V1vGK45HTYW27mQtlOsH
	 aMsR9zeJ3cEQFw6WTkQ8pataLFsAr6SHmNf/l4Rpit0zQdTkL03EeJMRwpIiHRXZeeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547372;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=j7MUXDzlIT0PW2MfYub+MkdZsosdGQUtDZ32PXdcaSs=;
	b=TmufVwYRh403kSIGo5SgQDGMqL2iXv4VBEXaIOgly/UgJ/o5x1C2Nf1qcqb6qDhS4aPe
	 5ayizblrk6nh+0KingTFwyYlpZYatvSv2NLXgRSOniIX/WwrRyLDKL1bf5sR3NBfCowHF
	 ghDGE8PfnMs2dflCgZdArcDZlGW5GFbi8QVOWmLbsxsiIy+uUpycRsNC2dqWEy3u7DbIy
	 7G6RKy6pmiRGk/gl2r0hiWAFa4+rFzsrXQU8cAsLDDNrBvsdR7atFV9G+IAm5RWvQNPTX
	 FmXPhXryY5+BIqAAoM+hXF88cvfo6PaCUMGmQF/4NIIGLZHG43mOXw4ix3mPwZzmwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7Oka5Lw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7F0606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 08:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7Oka5Lw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFA131F00A07;
	Sun,  6 Dec 2026 08:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796547371;
	bh=j7MUXDzlIT0PW2MfYub+MkdZsosdGQUtDZ32PXdcaSs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q7Oka5Lwol18QyW1H0nphUH5CqlMo2WQX1RuHAtq8TgI11GD+O3FN9eZF+aVUrxrs
	 dOCimclF6bG/4GXInMEq94Dy0Qs8wMxyxzkcY82q3W+ie+HwxOS0nJaqYIdYrcUhyL
	 q59C7q3efy4tPQ9l0suCs3NHHrsuNCNIYHBeQj12PhA61Osf8N4ng6ZOAb/8pbuCou
	 MlrFPMgPr//xX9Q/oyHnRs31RjQ09TT4Hp+JMBi0Pe9hiTP5WJIiJ1wFgrmUVVJIvk
	 dYPnX177zKjnyLAKR4dcR5RyuOt0yZZrO3zomK8bz63ta2s52Zplv8C++PVQ7xXC3a
	 8Gx2ml5N8Y5eQ==
Message-ID: <sashiko-outbox-252301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/erdma: free common IRQ before destroying CMDQ and
 AEQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261206084019.4331-1-zihengw03@163.com>
References: <20261206084019.4331-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 08:56:11 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> erdma_remove_dev() and the error unwind path of erdma_probe_dev() call
> erdma_cmdq_destroy() and erdma_eq_destroy(dev, &dev->aeq) before
> erdma_comm_irq_uninit().  Because erdma_hw_reset() does not wait for an
> already in-flight erdma_comm_irq_handler() to finish, freeing the CMDQ
> and AEQ DMA rings before free_irq() can cause a use-after-free in
> erdma_cmdq_completion_handler() or erdma_aeq_event_handler().
>=20
> Similarly, erdma_probe_dev() requests the common IRQ before initializing
> the AEQ and CMDQ.
>=20
> Request the common IRQ after initializing the AEQ and CMDQ, and call
> erdma_comm_irq_uninit() before destroying the CMDQ and AEQ in both
> erdma_probe_dev() error unwind and erdma_remove_dev().
>=20
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
>=20
> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206084019.4331=
-1-zihengw03@163.com?part=3D1
