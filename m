Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638911;
	b=2yq6I9sOyKm48qxlhnE/PN980pu4FPnCeURwQ26c8VjQo++zyXySx8Tqp2Al7GUCodwL
	 27La5vzV387Hkb4N9v++YSVHVdNNpKbOdnFl7ChPVPFRmmIfbIln3L4chv7IcngEXI9hj
	 KnFUHSqngd+ga8jf0cC2OAcEFgO8IR9Etg81YXZhGoCcpik0T60bck0Z2aocVH3eIXa30
	 l1ypImRDKfZ7+To07opbo+UrGQA9db/lXh9fEYNJayIiSss34N+/sa5IGgs92Fw5DOrdW
	 G/zz1Vqx7iJFUsZqmmuf1L88j7CNoDSGJXYNzQjnamBwpdEK4CDQgTwukGrNFgFyiCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638911;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=qhFT7YrApzcBcdCExQBndcqDdomsSKhk+5b+2m6gNvBbxg9jLXRu12IlQ7yTPyjHp8Sa
	 BcagBsHyZpCAXEo0i6U/Bfbk9qaUiHPxMxQkQEUStTtIQMCetiHiCiR4DQgkw/oJlB+KU
	 uq4EVOvKUswmSYxccSarJvxwqv8U7ucT67y91XIqDu0ZMH4AKqJoEFhkfroh+QZVi0ocT
	 19L7v/s57z1FYHW1ejyg/bXGNLxAzi2K7kQlieA0sFr/nu7+rAJX3vo49obdTZoXifR+G
	 u1wxkSUp3H+nTrfgl+jDK6dQzdLVTfrzuepFauP1aCd/9wijNV85cCvruQiz+U7C1Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWp+XkkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB3F606A31F;
	Wed, 30 Dec 2026 13:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWp+XkkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC14B1F000DA;
	Wed, 30 Dec 2026 13:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638911;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bWp+XkkRuJZBQK5Hfo2Dw9KpA+v7VfcJ7k2f/ipp5MK0a9ew9oKpaHWY4AOwAvq5g
	 YeMeefU9/dqznaffOXSY6H3iq+TuFyxSnd7a52crEtvsHOv0oYB1WfKVsqd4xji74h
	 1sk7flrVNaTr3pa4CidkoT2avdouUvbbJWFbrCNinwAejKKbTfj+n4mBcDPusDgiWY
	 h3/az1XnZnQ0LMtR8edhKijFt83CFEKcssgVXwcEHvlga98rG50GNcDb65Jl8b0Ny3
	 98hzwbp8RMZk/pQJ+YBC1ns7izrV6Bfrzs0JhwjKO6WFzkYJvDKaHfgaInUCqikIvD
	 aTzY4QJpNkKtw==
From: netdev-bot+sinfo@kernel.org
To: Sicong Huang <congei42@163.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, borisp@nvidia.com,
 linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net] net/mlx5e: kTLS, Disable TX pool resize works before
 list cleanup
Date: Wed, 30 Dec 2026 13:55:10 +0000
Message-ID: <179863891031.3287.10779013911800583037@kernel.org>
In-Reply-To: <20261230135313.599979-1-congei42@163.com>
References: <20261230135313.599979-1-congei42@163.com>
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
