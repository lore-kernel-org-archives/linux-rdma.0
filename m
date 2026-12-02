Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213906;
	b=SEk6TuUMd7XbSwl5HdjxtAye57tgZYQPLouoC00sb2JCPKHHV6QQCjAL9nXQB6cbRhLe
	 usnUXMf3rBA/Z488ZUGSP4qiETjFIsptLjjLtwug2JjGPBireR6L9j0pyrwKajuVdlrh9
	 jQo4p2fwpbdn9BCY7Mo3D8M2MvRTema7vLZo4fCIfAQhkR2WnawPLuIoslO99JVIuixAo
	 6/wLaHeTKCVpYHLQYLt4ESqRkGID3nkip6Q5ENMgl3G887iG9D4gb/oMVCjKHz7WgkYVz
	 xv2gESslQsTTBHenWHKQ8MzsQ75t+d5u9kTcoFzYB1Jo9gii/gM3+7d+sE5zP10r+/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=gUdCugKhTlr20zKWvaMyN5l37YytFd7Tfjl7fTs+0bKr+btG+GUus2WanKtDgmDMcSaz
	 8GVZNp8hneZB0urYfpfHnXAu37WeYHX5LdoGxd+u1MYS1Ftfm/BoTSIi2Ir5ioZ+9N1U5
	 Gsb6kwdRC4hUa9seyRj+N808moq+AFwOuheURyHq0HcaCZID53dD6CGVLwEFT7arY1HzK
	 gAnZkeZPGhUeG9gWtnEiOlFE9g0B/S3ZBoR0u287IAG3oAWwAhZKcjKQhOEu92LoOghSK
	 1lVBK2GmAfcTTO+IwCErSy0h6FyKzf3fFTLkdsRafDk7O0iiO10h2dNcHyB9t2zK21Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDJ1F5yX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84421606A322;
	Wed,  2 Dec 2026 12:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDJ1F5yX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8371F00927;
	Wed,  2 Dec 2026 12:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213905;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WDJ1F5yXMLyzbU9b7eFmRZe1zrXl/ZpJ8V818szxS32gypQm3/YsV9yK1wmvwh5wM
	 zSJch+qPpiwjleRsEZV3LwyeBlvB9lqdRa9fgdlRSo91WaRr/PbQCDIe+AK96PO2sY
	 lfK5Y4XZLfO/vrLf11YIfwYb2g1zVhVN53wPAQLwDG1WNiCmcmPMTTr9ichj/6xAp3
	 WbIAxL3P2HYOhcAwnIAOma6oFpaf7RwumOq6LSGYC7fmdwz6SQ813Bt7MdQuAJlRCH
	 IjmXPRAlaeDU8kWlpnLyy8a3TMBR+1sp0JKqVPhvMrlXPyIVfDF5NRGylIVstNHI2B
	 oAtnply6t4fCw==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
 Mark Bloch <mbloch@nvidia.com>, Saeed Mahameed <saeedm@mellanox.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@mellanox.com>
Subject: 
 Re: [PATCH net] net/mlx5e: Fix the missing WQE count of large striding RQs
Date: Wed, 02 Dec 2026 12:18:24 +0000
Message-ID: <179621390454.3305.15450932707305622648@kernel.org>
In-Reply-To: <20261202121422.3422569-1-tariqt@nvidia.com>
References: <20261202121422.3422569-1-tariqt@nvidia.com>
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
