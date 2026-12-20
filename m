Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781486;
	b=Cg5zo3/ZgB0dBPjgdOg5Zx6/Ou3/KNvbv5S4YicqPCo3Rg5Dqo2qOrYOUGaTxDoff3l7
	 /deEaDdUbjkMupbVmcOld12lm35o0sgE1RM/4eeInv/zlAmcxAIFXfgpGPOPUye3k6YeU
	 OB1QBJ7iIl9dcRY07oVoC//1u5LY9L4JPNG9r1EQrLjOaWLCHyBFPGl5Sfxiu+5PaWHxH
	 NRwN6ZJCLeRAALHw1pRvVP1ytEn2ko7up6Xybo7TIz+iHiz3l+m2voVw6IQt/JsGxSwC0
	 a0t1eVyDftLFrlXGx+ocdQoBgImYZixigjmmDBNfcO9XcGEmxdTDxOv4yIGaK/V8WzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781486;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=B8xY0zOTW176Y85gUL+bCyDAyk08iAKxSkbVBlsellIgp2Y8NghyGy08JXb7zPBv0CV8
	 vWZ2w1QxOdf/VeBnBAdYghPU6ear1ifTZOqh2eK+lIkgE+fScakwMS6iWV/6qimXbDr6b
	 0lo6wxWgNVJj+szf8tMTJw3EXoykGIOvQAt7/AH/XoYQDH3727V/gJpJ5rm/epcv8P6E3
	 z+Vwf5y/5LzRF88k5U2OFg5muBCuB6fNiw2nc4fbNF8EL9euqZuUvV4mp5nWPfXRHSRlN
	 d4ahDw5Dr0C5Q6E/0RSxackVkTQlDvj0gQ4n70rpE5s1dSaBIkBGv1s7iTKi7euac2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwELNm5z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B03606A32F;
	Sun, 20 Dec 2026 15:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwELNm5z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D365B1F000D9;
	Sun, 20 Dec 2026 15:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781486;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TwELNm5zm4BnwT7w54N1KIsEBVWxxrSZAPZbZvQ3pOL08cKkSOGgfSL0ojsvQGOMJ
	 Ux683M2SPtL9NftL73QXoRdkuyNtgmPPORzdUaKwrzct8SjGcysLGuPH4BhRJpjK07
	 4wQBug65CzY3+RV9f9Gw6kdhOuvyhBJ0JxsJb+kZZVdl31DKLE/JYrG0Wn+V4bQzw0
	 ngbycE4qxwTUu2P6DMZgqgdGfRjop0t2axJIXOwajKhJnrJ7SVvKb0k9wYmHEdnoo+
	 0rHdzsOXHH6r1quZn8E7t7If0Ch44k+aYFycrCs1yGnmLV1QXskviirVAsyy5UKKa5
	 Cu+QwXdwl+/4Q==
From: netdev-bot+sinfo@kernel.org
To: Ziyang Yang <1762197443@qq.com>
Cc: netdev@vger.kernel.org, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net] net/mlx5e: TC, Fix sample restore modify_hdr sharing
 across flows
Date: Sun, 20 Dec 2026 15:44:45 +0000
Message-ID: <179778148540.382735.1926829444803535759@kernel.org>
In-Reply-To: <tencent_C808CA81C14084116ED97F156E0303BB4505@qq.com>
References: <tencent_C808CA81C14084116ED97F156E0303BB4505@qq.com>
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
