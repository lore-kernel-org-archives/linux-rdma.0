Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601282;
	b=Kj8z3YKP6ao5SaEjdHqfhrpD8dzev2Ts27EjMvaln+0o4aoFSQMcVVIaOSfdWOj1zSUO
	 63GjjgC0bRP2BJNiBjiyklc2W9/cx7sb+f+m1dk6boyaViRZy79tYZvB2pmHPjOx242TC
	 Y9P93Qd31CIz2yoWseWSIrhYV84KbFxbRG7R9KV8yb18Gzvph4F3kw9r4HIX5IaXH29OI
	 FYFqONuu5JSP+Knxxv+FaqAg1qbX/Y1URLU/lf3EH3vsND17xk+9L/CFb0jYfvAkAct6A
	 dv5XINJoZYhl1wjA7xJAcO3zcTKRiW8CZJd9xC/A5xsN5rLGRn70KHUmyOeNBZgDmTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dwE8hKmTfJAeiwC/2rBKNUVCpvlGWEqrMeQmTCU7Fxo=;
	b=QvxgOrZG2mdwWVJqH8Gtu/KnO2+4FXrgOHJH0G7usBcqg2EsW1gnJ56IGmZ/3Q7ieeT/
	 QhHaUhO3MpMCw4kUD95mnRpD3pFXvxjnMxxZFaYxZSPOOf67bIm8SYe7MyB3qMfjs7WxF
	 dkgffzJmBeg9SxcrScyQWMwTUUkQy+yq9/Ca8XrPh6Xs/UwkaT5ffmCS4KUW1so50ZEm0
	 +NTQO6DXgduKv4AwutqeWJSvylEQRakFdEHK0uVjyx94dVIv0zb5Ah4doCE4uzg2TG52O
	 WViq9vl+izzux6oibBcCDXyNZDkrK5inA1seedjzBJHplXe1HfB40uh3of7lp7e+O1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3rXs2eZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0B7606A32D;
	Fri, 18 Dec 2026 13:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3rXs2eZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0E911F000DB;
	Fri, 18 Dec 2026 13:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601282;
	bh=dwE8hKmTfJAeiwC/2rBKNUVCpvlGWEqrMeQmTCU7Fxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J3rXs2eZ5VlHBlAzGdipdEv9LyPxsEVzMggMre+M95Bxn7bNQhiWsEd1ZauOVElzj
	 /mRAU0F8w7sDIGvn+LZSUZWmgINa981e5xsCJJFK7Ck6FpFGSwlVtFPT0CDPDVuT/p
	 ZxCMWyF6sutqeWSqzQ+y+ASpu32BF44UjlD/Ej95R27aciQ9QysQtyqXiZwDMq4nfc
	 tK6KJksrj7Bc9Fk7gQT1JtoREsTaz/UZ3nL3lIU+uSCjS0goK85Pzb8vdzfLqikplC
	 BUgvUWYxL8XGkFdBGKCfGem1T/7Yxe0FMb9Zil1WvgfqYC7WumLykLUB4kpvk2HVGJ
	 25Azssq+7Vi8g==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: Stuart Clark <stuclar@meta.com>,
	Richard Patel <ripatel@wii.dev>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Mina Almasry <almasrymina@google.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	kernel-team@meta.com,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
	David Wei <dw@davidwei.uk>,
	Tao Cui <cuitao@kylinos.cn>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3 10/15] net/mlx5e: Skip AF_XDP provider RQs in the wait for posted WQEs
Date: Fri, 18 Dec 2026 14:38:35 +0100
Message-ID: <20261218133846.1145413-11-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218133846.1145413-1-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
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

An AF_XDP memory provider backs an RQ with UMEM chunks that come
back only through that queue. Currently, activating channels waits for
each regular RQ to post its minimum of WQEs. An RQ of such a provider
fills from the FILL ring of its socket, which may stay empty until the
application gives chunks back, so the wait would time out and the
health reporter could turn off the ICOSQ.

Skip such RQs in that wait, as the XSK RQ already is. They post WQEs
as chunks come in.

Nothing installs such a provider on mlx5 before the patch after next.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- Split out of "net/mlx5e: Handle restarts with XDP-only providers"
  (Dragos).
- Rename XDP-only to AF_XDP memory provider, see Mina's review of v2
  02/15.

 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index fdfa7c5f7f51..c9d9be0ce7b2 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -3103,6 +3103,14 @@ static int mlx5e_wait_channels_min_rx_wqes(struct mlx5e_channels *chs)
 		if (test_bit(MLX5E_CHANNEL_STATE_XSK, c->state))
 			continue;
 
+		/* An RQ that an AF_XDP memory provider backs fills from the
+		 * FILL ring of its socket, which stays empty until the socket
+		 * gets its chunks back, so a queue that restarts under a
+		 * slow reader would never meet the bound.
+		 */
+		if (netif_rxq_has_xsk_mp(c->netdev, c->ix))
+			continue;
+
 		err |= mlx5e_wait_for_min_rx_wqes(&c->rq, timeout);
 
 		/* Don't wait on the XSK RQ, because the newer xdpsock sample
-- 
2.53.1

