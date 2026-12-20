Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727494;
	b=NAboiZwIJQIHMTdrolIV6cwUEShGL5w4BqdlytW/0BCVVJkS1aJRXvsdWtctBnFGF0zy
	 mJKO+KqO9kxtNN2sjWpvDX/KVXjOvU/QjJnPqFIkKZp0ZVUvG1tZZb8+e2a0D6OxCm5mQ
	 BPSzDdkhyV1igMEJrx68qNDGjTok4LZot4tKpoJnuYT/SSqnCGIp+YAE01qnkEL9ACDCp
	 8N2o14yZMfwT55XrOBhVYvS3BDz95OxM8cEQFR8wwlMWx4XIjsX6vVB00sMVnTnmRBwRo
	 6f6RPIZnzK3mcxqIsi+Da2H76X2aXGFwpZBEPJS1dowxvUA/CuOdU1wrztKJKkpFqcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727494;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iyWJxsUjUE4yWTJYD9zKJHi72swem79wqdEcx5r5bFw=;
	b=alF40hgBrQSwIe74G2ICDRsFQq9EVnTuW36f0lhOqq9Ge9Y2fTJFL8gCqAqK2daTXA71
	 CDZHfqkaAepWWeIAULbThl1Q34B4qnWzju9PKrBMPChqL84Lt4rYoru6qRtRYaJzUb5Id
	 xt8JmxDv6y8suTLbBjoHKqt/sqlmyrMa9fQ6mfwm4bqDQj/9IDBriiE+I+hmBDh6IetTc
	 c1AMCTEUTRQ+giWiuiF5NFvimaEHcpnKaKsqB/574m7ZOaWtCzMj4Qt6MXK1Rnrmr9BZJ
	 jipVyXWbjfWFm3fJbn2tbm86cYYMuxfrGgTJotabtDVU8UxU4UrrXofTBBz8T94bWqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdnKBhN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4AD606A332;
	Sun, 20 Dec 2026 00:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdnKBhN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 156931F000D9;
	Sun, 20 Dec 2026 00:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727494;
	bh=iyWJxsUjUE4yWTJYD9zKJHi72swem79wqdEcx5r5bFw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hdnKBhN2MZ7OPHAhDLtG8fzXOG19/8J3AiWN4STAtr2jZtJCcnHRB5WtUCDxGqCXo
	 rj4hZl8fp38EgYARYbSA2bZ8cgFZdA8ZEHDnzdb0NRjZoxqmAVq69S+EdTVAI+wh7Z
	 k3zUFAaC9J6MGJOMwD/8i8eMvhr0UVFOzJudm3b08pLLM9JET9EABfVHPPU01o9Te+
	 la8ab+Loq9wjF8+LzqD4A49pApcBUrpaVcFsl/iS0uQ+aI7COnx9q7xIxQb+2erHQM
	 Ax4bI8NLoNH+PrxwfhG90GHr6nixMHxhCAbgxmuaANRI1GZ5baox2gX/3+kePGAI7Z
	 nnT4WLqQ7S9ag==
Date: Sat, 19 Dec 2026 16:44:53 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Mohamed Khalfella <mkhalfella@purestorage.com>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Mark Bloch <mbloch@nvidia.com>, Yael
 Chemla <ychemla@nvidia.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v2] net/mlx5e: Hash aRFS-steered packets like
 RSS
Message-ID: <20261219164453.22b8e669@kernel.org>
In-Reply-To: <20261218220314.1472481-1-mkhalfella@purestorage.com>
References: <20261218220314.1472481-1-mkhalfella@purestorage.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 15:03:14 -0700 Mohamed Khalfella wrote:
> aRFS rules forward matching packets to the channel's direct TIR. Direct
> TIRs are created with rx_hash_fn = INVERTED_XOR8 and no hash fields, so
> the CQE of a steered packet carries no RSS hash. mlx5e then leaves
> skb->hash unset and the stack computes a software flow hash, which
> differs from the Toeplitz hash the same flow had on its RSS queue.

Unfortunately you posted this late, see the net-next closing
announcement:
https://lore.kernel.org/all/20261218131216.75238d79@kernel.org/

Please repost in ~3 weeks.
-- 
pw-bot: defer
