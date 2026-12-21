Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839142;
	b=mzyVyFkP+D3mQ4Av95UgT11zvju2tWvZQC7Ux54Y9bLd/BVGjMwI6fZzEPiG5Q+iXMHJ
	 gR1YhmZ7STRV+dNK9Ut3C8lcWyChAYKf9WRjYzrlQu8MAE2BfQX/8HNJzPsESZY/D1KEU
	 meIyTDCwv0j5mxt2nv/k6wFaRFQ4mQoJ5JjXE9x6OczhP6e3wZ40wh8g5QnJRYlbK0MDB
	 Jhs7fRCW+oEWg6RyKcZlAADxgn8BlKWLwFnkXgVJq9oCnHGZerL2IKjtDlesvLPyHDxVP
	 K/i+v4R09M9YhzW0YozpVMxsJXteaaQQndwb0Kj6xnUr40dSw9bQITjmUXOxbvsqaDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=ic5aGHl0skYCPyEtcEhuRjgwP93eeajlLX2+KOAtq7Oj82Gflc7iKv3g9qc0sXA/PuSn
	 9dYNjXQ8lkeihNFI34afNbU9z2zM+QJgIxR4MPLBOF5LT19tipsz9FgiN2zNkVODweE0O
	 TEHhzx9ddjNju95Hh6JeTCfR8mXkvR8pP5bvuVGV3+dfvwsr0lxoiZgt8huXvp2WJJS4Z
	 1Yswbc5rQiOPni3EDeNPXGqyqPpEJlRsfx2KLbpYHReu4SNR/vMjSl4b2tXTR8xKE/WX/
	 MDyRl7zZMA9vYzFhTXP3XOtMGaBD91XKnTHFwChKwlavuJkydX8YONy56/AHC6ukdEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQTAhFeA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2268606A334;
	Mon, 21 Dec 2026 07:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQTAhFeA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E04A1F000D9;
	Mon, 21 Dec 2026 07:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839142;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TQTAhFeAUPT341WWPX7gFJj812En9SNd2CKKjpFHEnMiVxh9WyP7NHy4sApy8YrEq
	 hKlGmfMyNtO9LemdXrVJvgLN4D1gGkJmTaz8ES3Mb/LaMsCeuO6Xq/X4vXJMq41pKq
	 4+8HEXR9vRRZEbzviVz4RswLad8QYNwATkrp96jHSOUMkNrFyU4UjkST/zzD7zwPn8
	 VNwsm2QSXOXHI4FqJJtGvKKCQPkAzqy73Ym/TyI+2TkGOaXwFcdLI1/KHoLN35QQR9
	 jRgc7XLaSpsvnKXLi5/nlhSAL2v+tK8pz3ucj94l187Zetg1xyjszZu7zKlLGqA9K/
	 4AM9zN9BsSHAw==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Aya Levin <ayal@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
 Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Maor Gottlieb <maorg@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>
Subject: Re: [PATCH net] net/mlx5e: Fix promisc state when the promisc table
 creation fails
Date: Mon, 21 Dec 2026 07:45:41 +0000
Message-ID: <179783914111.382735.17378390040852571146@kernel.org>
In-Reply-To: <20261221074249.3076978-1-tariqt@nvidia.com>
References: <20261221074249.3076978-1-tariqt@nvidia.com>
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
