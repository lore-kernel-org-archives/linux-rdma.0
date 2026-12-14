Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274946;
	b=fNmxAtf8GYhpRu2kk/BBUTo2btZAArGV8QpzpooeFVi0QYSVuaJPn0cXWoZq1d6G7D3z
	 ZvIzxtY+Uo/mUJU71rSFMT4A6AdkjJjMhaFKKKkDy94yv0dEK76J0TaJuECNfAKFwoOnh
	 PljFeUH0C3Fka370Q2pb/IlB+FV3AilDeS5VDRAFzdvgX8PRHZ8qGVB2s06yL5HLWOHIN
	 7Tcey+QFTNNWCCCwLIoertuOTYmUu/W7Uuj09vTbFwUfIYm1MwB0I822Q0guqlZVZ+bvl
	 sC9f0tHza5uaxKc8vyKBNDuloP147Ji44nNeWQQZNVlzNvfWiApYEt4sVGoWdGlyBfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=ot/Y2fXpf2qf0GnoPNLQvaaPNUrg6ZoFSgDC3j0oVOWLUCcGOxRMeQeYk6ZpK0b1WRib
	 8RNFwyTi/U/sahHRlJqPsoP1AtMwP6ycWeV0Mc8PqpD6UxvIv1CqRZDte3zR09+bt97GT
	 bBNQRbXH3I7iulvHp53DF9h2sE+mvUsfRraZ0aiuBeTFJMcKxk86EzLIRXE+MvEcwvH0u
	 tK9oG4ZkgNNGLi9221/ymcke++g3YsETyRWDjTWXjm1MlxbKXWL0+ZJVWCNBVz+nWMjNb
	 zzmda9CVSoxG3KqGz9r7FMQjd1UcUcokWYoEN6rusiRZvuSMPOsfj+82jmA0hSmh8vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfAUhH4N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B923606A31D;
	Mon, 14 Dec 2026 19:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfAUhH4N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3B8D1F00936;
	Mon, 14 Dec 2026 19:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274945;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BfAUhH4N/V82zwzmf7CH33RHE5Q4utgJz9wL9Pr9QlH78eaHcab7BtdOAYm5ZS6dN
	 VhGfgd0sF6hv2F1i6uK4z5o6aJxn+8buX8JdKX2VGsF0DgkTIZ+d55AvdPDS8FBMM6
	 3UhzlqFaDHYPSF2SDnvIj0OEtoIBqZOzl9MGvuB/N3wvd2Mn8lvA0zHl6tgf4gcsw1
	 FgdhiFF0tdj3ukmMHJ2ujoHJv5Dx/wYtibnb9AbRzRqxW/yWUZTcAFgoTDtMHq7a5l
	 BTBS3QxRp4ZHKyODch42dkvbNj74Yb2IV9AwnYBmy0YjDVPB/ZmWotFGvvBrwwgh3/
	 ZXpVmvBCPHtyg==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
 Mark Bloch <mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Shay Drory <shayd@nvidia.com>
Subject: 
 Re: [PATCH net-next 0/4] net/mlx5: SD, fix the vport metadata of SD devices
Date: Mon, 14 Dec 2026 19:02:24 +0000
Message-ID: <179727494435.3294.5246739619460999287@kernel.org>
In-Reply-To: <20261214185738.523873-1-tariqt@nvidia.com>
References: <20261214185738.523873-1-tariqt@nvidia.com>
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
