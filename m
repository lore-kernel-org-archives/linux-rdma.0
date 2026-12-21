Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847190;
	b=3cjodhQTMLe5a7kLYfqqDD4GDNYsHguz7KgL/3yOPd52A0wu9ob9xjoN/yU7AcUTgSzv
	 wY50RVR1L3yzKpZa6jiP9ZYvM5PIRRgZF4MXZ1tDjNnHFZYcGYbDBq1NdSxm9NzVq0RrS
	 dM2KXLfqehc4aXBrHLKrD2Hr1vadVpZosLv5T1kzWkjYQYz2ye7i2FPnDB7prbQbt5noB
	 sHf8jP1DGQ6fgiTUkgc8eZbmDhIEfNNyghXtveKmJtHTLos7cYLlNPxwAw2wPsmNGz3wV
	 7U7fAZz8HGaryd73PoultBc2zCwvN+9v5NASkDjclCVhYrjsaE3+oYQ+y7jjvEJi7aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=k0cY2YsNbJ0WrQ08nXt8FtDoyBTiEuNImb/bygaZMYI4XPR8t2V76dsYBP3kk5Q+AFYk
	 /TsYiiIU3zFczH0jnGIEtgp6c1hB+sk9xaqFRShs+EzNApmYklT+P1Y2N1kVTrvm7KjK8
	 Wjpq4DYAPCzfrWFdJUeVpM8FXjwa2jyJK3ipu2B7n01Zk/CPCBYOW6DcNIKDEJjEMRs2E
	 OvLTbFzXEPgGPUKpr/v9UWioasymPWIyenz+4+gK+OOKNxdu3BWuZwtuLldCJOcePPBgO
	 cLTLw6gkktvCkoCOpffOzUTeerRlKr1g3glADf4l9TZq4KLcWTvmxHxGSmUVbagfuWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxfSnrPz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03172606A335;
	Mon, 21 Dec 2026 09:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxfSnrPz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85A61F000D9;
	Mon, 21 Dec 2026 09:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847189;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FxfSnrPzUtCnc+2EDP6zWo0DgEdgzKbv1ElWiXDha8rCRJlFlJYn98/eOIL+BeMov
	 aS9W48cI2+mqw6jZUJ1MrEgPzo6qIYgcnbtwrgW1VTLmpls1r+YoaZw05glZzJRdEV
	 ziaXiGMnyPmBgtL0UIJ33VByy/igisxB8UFpACXuWl2i5mEIdxxIj5cRUP5rO2u4kQ
	 vZfIBTN5dpDT1NaCF/Aop7wIbAJ8SosExfiJKht/O/5Da7cgGFrp3hbCeiojZx+oaH
	 VcVWje5q488Xgb4kG1jkdf6Y6RtTn3og7GyIoFKCsaU18N80WMDmKeY+HDwKypE1qH
	 UO5cWjjShIWQA==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
 Maor Gottlieb <maorg@mellanox.com>, Mark Bloch <mbloch@nvidia.com>,
 Saeed Mahameed <saeedm@mellanox.com>, Saeed Mahameed <saeedm@nvidia.com>
Subject: Re: [PATCH net] net/mlx5e: Fix L2 flow table index of ethtool rules
 with two DMACs
Date: Mon, 21 Dec 2026 09:59:48 +0000
Message-ID: <179784718828.382735.11372552325274617746@kernel.org>
In-Reply-To: <20261221095613.3189079-1-tariqt@nvidia.com>
References: <20261221095613.3189079-1-tariqt@nvidia.com>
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
