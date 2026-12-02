Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240934;
	b=VSYWPmcEYdbtnd/85kAzk/RZ/+rv5ngg6fqjI2+dddDEEgwc5TGDEg+CS4awuNkPGhla
	 +SI0B/5QaBvtd+Uu0nrBZ91ecKbRQ1OhR+GLHP1IZ9F/MjnKe3G9mTDluHCmeOJvbLdkj
	 SJqvU5seZzeoDC2tsUwP9rSMToeSLNroWmvvTImLxKLWtjOQS+7hvZY4V3ElhRf1gTfXh
	 1/Mo2nKURCFkCz521jjhfJSngQzz7lKXXVTpszsXFeeaRFF0Gwg/ev2TDXWpdn9sWQdk0
	 aI/TRIKtFb9LKXKbo+GjU+rloYQZGpZ38omjRO1R1ezQ1I9g7L3kSJLsQHZHXLJVuJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=y97uGb/RBGYKKoL5c6v1DWAKhggZ3PL4MzoQfCdwOPqK95YSaYhDEzHlYt6l7/iZkT1E
	 neemAXawbXA9Z+SA6g1PRrunO5MxQpDgNuK6hZFBf1c24nqJ74n55jPSSa8g25OOBMLB/
	 +yucVRD0F/UV1OOfww2csjVjaOlUifKB3ZFOiAouq6uZhJfQQtScpMl1XRKFjhBs9Q/Bv
	 qsCx2y4U5p/04S7UFtX1y//6SolCj93VWzz/W+sOt1DrnDVzQLTnj4uwRpyaSnmRzwWKe
	 Dr3qFzxEIoR5d6pQ4ZkI4s5AVCtiQvxX/8eQOUPqnUvLtlJHpI6fM1rL7qPV1+gGGUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYFWmrD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F33606A334;
	Wed,  2 Dec 2026 19:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYFWmrD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F4EC1F00897;
	Wed,  2 Dec 2026 19:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796240933;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LYFWmrD3uYAAgWUUWbZca3fGigzba0k0a856JjhNMf2yMqxgzZUSwzuspc1c2Shtq
	 PZyIQLAQGxu5sMKmjvIZTcT/VByyvnTjTWmK6mM5bpHJhXld/1nl0FGnC8ckQdglXK
	 NuYkIkZj+lLVKYn2YrLcwv5P+MtiRm1T856MhF/etJsCwsw+fo3ByTA8qqIjotsoQ2
	 eYog22+OlSOpX9nTkOjkPb531XMDiA1LAjXne1kb1Z/EMdvjYGljgAM07RuWwqILiV
	 hGUzXuVDLnIqZC7WzYc5rT6nSS12mOehKixYQh8rN2FNVsMNthT7PN6U4K1+MnXJjs
	 vn8J6DxEweOpA==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
 Moshe Shemesh <moshe@mellanox.com>, Moshe Shemesh <moshe@nvidia.com>,
 Parav Pandit <parav@mellanox.com>, Saeed Mahameed <saeedm@mellanox.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Uri Dar <udar@nvidia.com>
Subject: Re: [PATCH net] net/mlx5: Enter error state on surprise removal
Date: Wed, 02 Dec 2026 19:48:52 +0000
Message-ID: <179624093212.3305.11513983862207296967@kernel.org>
In-Reply-To: <20261202194317.3593082-1-tariqt@nvidia.com>
References: <20261202194317.3593082-1-tariqt@nvidia.com>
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
