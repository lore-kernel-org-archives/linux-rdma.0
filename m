Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847794;
	b=wBKxE2orcdeJCRNLi1K9TCgxyBVfXjWxpcRxwswRNExychXzNOVs6MX+Lgi6WMtvXSQ+
	 GxN72ASsLd2KPkj755N9sfvYMK+YAJ2nmvCkugL7VQXRbY8q4tORi5j65ZxGA19d3dTgT
	 g1PXRp9Rwh7/6Xx/GE1dPY+ijbtwd6G9P6FXTCGrCM1eJpdfWyWSszyPwaFQCDcIlyFmF
	 rLP/SAiZuuIMa1PzJIySugE4Lss1pqUcM57CChVZRND4/sYDiLXmUMTkJiZYbQjaB8TRl
	 NIBZHToreHuM/fDiIVJDxdGWBX9R+YPwj7nl2n0pnOulf5NgOSJODFFWjbPsOXBfs7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=jnrHPKn3mSiFKAun/FgcDhT0iyjEWWrqnOYreCGj53HbkcUkU7OG382MlG84QEArjy1s
	 nGBaMIad3ASXGntbpVaxd94RCgEqkHIwmQR7H/4rM+10rSFB5H/Yzvxe374GrmkSUoDja
	 t6E9QCF+3vdJ3X7KmEE3RdqBHEP7m4si2SSfwQOR3WJ/xf7Wts4cunx1pKf72YgPsy7TB
	 RVR8IewQ4R/FnMah/PwChzoMWit9rbW+zTvu5nLDsmncRlQBrM2eIo3px9f0cgx+YlxWJ
	 WQiJfQcQOx+fiBnBtz5zEoNI0EVDqwdP+d89aBz3L+44YDJCXJBvhzcUUZ9oN9hV36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUL3GAmy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F74B606A339;
	Mon, 21 Dec 2026 10:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUL3GAmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3761F000D9;
	Mon, 21 Dec 2026 10:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847794;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aUL3GAmy+jI0Iog1hC3Lvqxma3nHHr6/g1C8OkTNdvOmD0yrSXgSX6D64zuq/mjhW
	 yVDnL2K1n1joirKzplxGe8Jzy+MMmrBWf2JstPv+bbF2gwUV0rQp9UkY0U886nNjLY
	 H++NAchdfoq2KHU5wZNkBHxd2wc3B75FsANQ3PDLnHaiJ1nm+lnf8dQemdQ9WOrWTh
	 A5ncqqHVTzLG5XBdbmVs9oUGH/VzqGfri9cYa83IHHldgaxHom/Nt9l7SYyoCvI6TJ
	 QzqMeY7zjFGmi2DAZMCzjOVNkkLHkorPHFVRN/5HEGf+ciQQK/vrJvCxUii/QhS4YY
	 boRjWO/uGPyEw==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
 Mark Bloch <mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>
Subject: Re: [PATCH net] net/mlx5e: Fix check of Socket Direct queue counters
 in ethtool stats
Date: Mon, 21 Dec 2026 10:09:52 +0000
Message-ID: <179784779286.382735.7827070398009776860@kernel.org>
In-Reply-To: <20261221100559.3191430-1-tariqt@nvidia.com>
References: <20261221100559.3191430-1-tariqt@nvidia.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
