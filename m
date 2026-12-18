Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610894;
	b=I2ufvK1R+StxCM4fxQ2BYPfYUIytibJPINXfYRDZY4sjC76ho1ZiahJW/5APH6N9Vt9C
	 6cDyk60fxf8T3YxodzpYpsAnVku23lDV7LmS96R/4X/PtRzJXlQucQQ+GYfmOXV8pZxYb
	 tkp2PnJcunnZnETNfWXbki+c/eocpZlRaPOYHXmU0bL8tFG0Yg3b9XnzzfTLwc3JokbIm
	 9z+ActzqlhstJuv/3JCW3hF4HIxnaABlkB/46vzlDw7cLwebMJLrPR/Dz42zEuTDcCbNw
	 bTgb+fEVUB6MXaoq5CSM/i5vO5gKMl1+Jqjme88rXD2k+SgaxYpZycg8hCTVvcKaVjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=obmwuPZ0XYn9Pro2S+ZAPTE/A0Hj86TGhh3sKesxuqtWzqQrtrA7VK04/hjsndksNQJf
	 Imb7Iig8cQJJ6OCI50mupsh1EKPG9Dgk6zDdfNnqBxeWp13khXnIH6+pvK6yCZlADD79t
	 snWnO8zUgIi6ITDSqKOrC8HvFVFQbzr0bL1IBo8FSUy3QNGwOlDfmTHatFCZ7nAUuRUZf
	 ZIUK1VlZDKcgo9IQAfyPTBvZ1KMwEMo/6p2WPL6y7EJNNkxMwrjEzCjnFmc6iV6C+tYmG
	 krEgoumisSq63FFBfiud+we68y+fxwxWEUJ3QkdBhgW3nopAB1xeEY91gUgBZr6HTiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eT4SBRrE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BAE606A691;
	Fri, 18 Dec 2026 16:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eT4SBRrE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5681F000DB;
	Fri, 18 Dec 2026 16:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610893;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eT4SBRrEE4ZgaKaYa+ndtIZF/wAgBBXi1m99sErpLbZuQ73WGBtmlupa55zEezcU+
	 p8svdnnAI4yZVMT85Q52CHntCLSiPCiheBPFIS8ctTKqrE8BryT/YI+a8wBu9cmvVJ
	 LAWlPmzPycG+y65g4omw6g1tXa5ax8/5fU2Uq74kTChbutL3wlnPKQOL+6+0deaOcg
	 tWA0ryNbuKWx5oGTCQ/zTPX8DnYUjtsktxuMIEtAjunAN4w4sAB/WTqVVih3eEfcKf
	 aV6S9BuPVk0+gFK16hsY2+/iK38ajtmUOV6M/RzFWtTriiQwSkrE0nJRHUjkK4gBx6
	 hqClTE+K2eDNg==
From: netdev-bot+sinfo@kernel.org
To: =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, bpf@vger.kernel.org,
 Stanislav Fomichev <sdf@fomichev.me>, Dragos Tatulea <dtatulea@nvidia.com>,
 linux-rdma@vger.kernel.org
Subject: Re: [PATCH net] net/mlx5e: xsk: Don't call virt_to_page() on UMEM
Date: Fri, 18 Dec 2026 16:21:32 +0000
Message-ID: <179761089226.382735.13391550113298085916@kernel.org>
In-Reply-To: <20261218094821.965419-1-bjorn@kernel.org>
References: <20261218094821.965419-1-bjorn@kernel.org>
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
