Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007186;
	b=yVqLifLEiZO8ELp6XdSmanpBNYKrhMwL48KlT9rv6b8gIlTL5tzmmfJLjWjyrKM+ZNHc
	 06YZp/nMXngux2j0IwvGHBJCuUEiR0hMm/Pv3LEbAWwYOMOJ4hQ1Iq+S2DVs3Jtpjrdxs
	 1dtB1WApQf69eFxzUnBpsxjlIQoIzHJT4cf0HieJBfZINE0DlAdenvBNdn6viupJnzuVE
	 vCMDOgAzyqLlGMcgxYCYYx+HARP4w//mTfRA3SjMp6cVL28qw+O1s0t5qv/iw2UrLFV6r
	 YxLhhrSY9mOYwkYBbr/537CmCU9Oz7Oas4ciu109j0rfaB+Xsne2raLw/ok7GljOcug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007186;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=Ck5O/jwn/rqGQ8FpA962Hz0Y8MS6KpjzGQ2eVUwv7azSf1qTaVolEUtxdt92bVO6sT3C
	 KXLjxB7DJf0AqNucY0CboYNhQxGmGL9hL1GBmgHBD2nen5dXZYy/KthZA0MTCgV511JUC
	 x/OsckQyLAbHYfie25fJmdnFIUYvn6KbX5xlULLmTVqUdoObDIHA6UldUrUX1+W8Yt9UM
	 DM4goJGnSoCLn7yMweLdyTAMn+MTOigoIsQ2ExYoeJk5/UlkgbLN9q/bE9057QwlRQV6L
	 zfI1agzJaLbfHrEEpkvHEVOI27Fe7R6wOi3/01/6UpIBq+Cyb/qshehHlRMEAWIcVYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dVv8D/yw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43694606A31D;
	Mon, 30 Nov 2026 02:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVv8D/yw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 699A41F00898;
	Mon, 30 Nov 2026 02:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796007185;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dVv8D/yw/XUNDEKPAXjhxECQiaWmIdFFYOpkT7W1TnFx8QrtTk8PohRcItqLFzB6H
	 lGZf6bUiVPTis2VLi4jg5yqX6Vwx4zoOhp82+C3GLvXrl+nrPFGRbqECQIPKQ4M5kX
	 I84qZZhfYI5yzo0ooA1CbcOCnJ/azae2T+jDVa+WV1Ar41CCiG+2sWQMSUTeIV3i7Q
	 5cYMnrY9kwRr68qYt/cK8eUvzn2llYpBRSFE/WPphqaKThX28pg+jnVYamzQw7e8C3
	 Vp8yr9+UH+M/SAjyeyrR02ytQ2xz0/prM4q1fGKP22NjIW2ztlLxTXzHsyS6IaYBpl
	 +5RcvqiuamMDw==
From: netdev-bot+sinfo@kernel.org
To: mdshahid03@gmail.com
Cc: tariqt@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net v2] net/mlx4: fix error propagation in mlx4_load_one()
Date: Mon, 30 Nov 2026 02:53:04 +0000
Message-ID: <179600718494.3305.3083691683714514614@kernel.org>
In-Reply-To: <20261130024959.13483-1-mdshahid03@gmail.com>
References: <20261130024959.13483-1-mdshahid03@gmail.com>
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
