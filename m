Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466189;
	b=4cR68ti7FOmp4U09u2XIKRIYIwrAqHp/X2csb5ATcXm+ZhZd4OkvpkSRmivLuMU4TNR/
	 Lj2B9umpA0QzAqDfHbnObgh95ati8c960yqfleLWhI0BBIwE11vlMEcfysXZsnX/l5UGV
	 Z3td4VRVqnBhvP4wPolETyPaSuk8HHqmNULpW6A6JDCrH3ILr5p10cxRPmFzWHYrVFLFl
	 0bxZD9DAiqp51tzLzB2bx8wUtaYM5cokiDDpnoyxSPcwFNWnxXUMujboR2ct/H5MXmJHd
	 Y0TgIZfvAYR8pEM+94MRroNiqTdAojcb42eKRaobLDC8GZsbpPspdLou0qwVhVFifYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=C/NJaTPH/pvLHjF4fM3b0oZDLO7LKZuwUDfhgTz6p2//lROCJol8DSFeSJMKlU4yVOMt
	 1kVuOeTnxYVsIjCK464fGnl5A5KKV6BKOJi1+S5yDRnh2Lu54oCRp2YCDxU9fPjJcvMjJ
	 Fi2PDXPNpvi9oaaNouLQrYYXrlxZ8ORW96MmDm7Zws0ZzKI9bwkJ86PegoqZy8k1sr/mB
	 wgHgbdNCT0tjRfxJmXJqq6P6cq9cYcNvs1mNeBWN7E7Lj5pCY1HkKlahY8QMGN/gItNFK
	 LrUFVtibYYgkCjobmCQVRh2riQEu/T9rOgPDzs0AsxAzo+hUv1Y4av8+nHoQgoH+4Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbyZpqxJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA78606A31F;
	Mon, 28 Dec 2026 13:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbyZpqxJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C641F000DA;
	Mon, 28 Dec 2026 13:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798466188;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TbyZpqxJQmvtuDWjqN2DiphZln/RFoPs37c8WNbB43Q2V5McLSzYE0XF/8V55Gx/N
	 qVFEdvhnexk2bDyySCF/lFQ+uqTowNKW/WUCsCfJHOTDT7HuT3g70zogSz1OfeLfh7
	 Mg+4z093gCZHkNm8EZ4fNEFRUX+lCf+2m+d0P129wmadjtBINoadwIFTDe4h6WOAsd
	 HFk+ppYNFQ3Mf97cApN9DANdNMRML1afxbE6y/DEAu12YSyc9jAn5EUFOeXEWoiPoy
	 3VrqhB/lPNgDSVz3TdMk6BIpUZq/JMLB9cF6Po3+N2d37hwITu7jh+tZBvubvdchGp
	 sbGOZVBdqquVQ==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>,
 Gal Pressman <gal@nvidia.com>, Jianbo Liu <jianbol@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
 Mark Bloch <mbloch@nvidia.com>, Parav Pandit <parav@nvidia.com>,
 Roi Dayan <roid@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Shay Drory <shayd@nvidia.com>
Subject: Re: [PATCH net] net/mlx5e: Tie esw & accel blocking refs to a tc
 flow's lifetime
Date: Mon, 28 Dec 2026 13:56:27 +0000
Message-ID: <179846618744.3287.9361957999211554336@kernel.org>
In-Reply-To: <20261228134858.1161490-1-tariqt@nvidia.com>
References: <20261228134858.1161490-1-tariqt@nvidia.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
