Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930911;
	b=vDLRG2/t2TH8KS3TpKZ7sOckmbPC6hTeHGuURZsCjQJZEWP7v5pc2SZVNgvu51/aSOii
	 nYCVIs3SDHwOfX66KgK2hb+z5riL0sLSgYLFgZUrlpA0uN00I9wP1UNrPaEyCtt/KsTVQ
	 5v4OaNzXp+ZDhVe0Bx3zJrFBAIiMINmR4PBSR/vYINIEziqr3lYbG3JSBc899xmAQUpLl
	 P27V2KvCXAN7hGDVAE/RXKdgnmfgSUZF76yF1vwkM6YRYM8RF/W9avlRscCGmRmYx/2DQ
	 ig68wZrZnz5kqD5khPx2ZJ5fl2U/Q5S7yTjS3o7LmsgNSJ7VLaGiZnORw7WurqZPD5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930911;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GFXY0KO3KB0dsfWUc5ue4XBWZFqnlX6em/aS/w/mwLU=;
	b=DgSjkDyWIFEZVrf9sxVE1CWCMdpQsWPMzd+6sH74T893xt2OGBKUmjVaLelYNHjiGXww
	 PCcyCJOicHqGPLOhBn/P8cysP4y/Y/FnNCq4y95B6Fe0zcYbe6PGW6lmRTDrj+TDs0ZEL
	 w42SFfFb47GDz56spbXS8dcPEeIJB1LJTD+Av8A9XX80WJCeqI0OXltGJlS3t+K9AMzOF
	 2a8g2AotmSHmi7vGOSyEidSCDB3F4UILPx5V3lFon6xtNN7qUOBoebmD+4B9qMYdLlMeV
	 YwdtzgfSHxAboVOc1Hf5UNFqxVL0JGR0cm/d6QRmL5zyM94EXfaC4pFfqO6nr7RtO1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CIMQH4/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92294606A330;
	Thu, 10 Dec 2026 19:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIMQH4/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920A11F00936;
	Thu, 10 Dec 2026 19:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930911;
	bh=GFXY0KO3KB0dsfWUc5ue4XBWZFqnlX6em/aS/w/mwLU=;
	h=From:To:Cc:Subject:Date;
	b=CIMQH4/r837rbrn6xYAnQ7Vo88OdQPaJ01A/KonuBQKuvNxp7TaNbuHSG6it+HQuY
	 Xdi4LgQ88WZBW+Dx3MECx4W+K4rV5R3QkXWq/7fGN1Q7jaTdsx3KGhuU5e43tWuJoT
	 OY2lwP5HzUmBYnk+UeP0YpKQW4BzxxRUuGmubs/LbYweHKPzPeCnc0q/3edu6uQYqP
	 f69Dr4GDGz+/bfkh8qknfVqrxF2+bzPtOe4wLjh9oiurnYDTX7r4ie7lV4GkKXOe2e
	 T/EKqeScUlSTOnXtt83Rdrz+eV88kSSW7BPUdNGsZNkpjzLI4gRZm6Loxe+64enF3X
	 3KtvN54V4WGpA==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	linux-rdma@vger.kernel.org
Subject: [PATCH net 0/2] net/mlx5e: Count frags freed by XDP on every path
Date: Thu, 10 Dec 2026 20:27:40 +0100
Message-ID: <20261210192746.3190572-1-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An XDP program that frees frags of a multi-buffer packet, with
bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and then drops the
packet or passes it without frags, makes mlx5 drain one page reference
too many. This is a sibling of the bug that Dragos fixed for transmit,
redirect and pass with frags left, in

  commit db25c42c2e1f ("net/mlx5e: RX, Fix XDP multi-buf frag counting for striding RQ")
  commit a6413e6f6c9d ("net/mlx5e: RX, Fix XDP multi-buf frag counting for legacy RQ")

Patch 1 fixes the remaining cases for the striding RQ, patch 2 for the
legacy RQ.

On the legacy RQ the warning comes from NAPI, once per packet. On a
host with a serial console, a burst of them stalled RCU into a panic.

Both were reproduced and tested on ConnectX-7, at MTU 5000, with a
program per case, on both RQ types.

Björn Töpel (2):
  net/mlx5e: RX, Count frags freed by XDP on every path for striding RQ
  net/mlx5e: RX, Count frags freed by XDP on every path for legacy RQ

 .../net/ethernet/mellanox/mlx5/core/en_rx.c   | 61 +++++++++++++++----
 1 file changed, 49 insertions(+), 12 deletions(-)


base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.56.1

