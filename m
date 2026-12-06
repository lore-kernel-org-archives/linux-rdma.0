Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583284;
	b=WnjF+pJcsNrZrwHXq8+kywPDV/d/HmovGo7dWoDUedckhZv6SRoYywzMKTQL0Ef8jewC
	 jeCSij6j6Uu2WwBxR7tZBUy8ieooQDxCHF9JEpPKIjCn9I7pedpZ25yjrAC23U0QhIc2j
	 1gB4dPJyA62XzbpwwR4Nv2FV8skTY8x4mHukJ2uJ+Q0vQTV4msEXt1HzRHKhdkLbbYfBd
	 qLPUZ0Argc9KTS2ymBcOlaE0rdyfj9NjpsF9u6MOuXxPkAUVv6PyKMcGr4C3XRgRjZ8YO
	 xgdAZz5yao8QVPiATMUhP7O0vgDAGP+XUTbgyXH/2h+OiJ+EJd4f2hrtlEFxuz83hHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/Q9Bw5tWHopTeqL19gZdoutWpM768+kVdSTF0P/bkuo=;
	b=0bzGaT1V47YsCaJdufnEvKjlmzL1HNpM5sIkS26YIlQWcdZJeuJboys4L2Ti/ZGQ1Qiq
	 0z+MBYQC6aUQfTCjvCOi+wUc9h1JmHZmLw3Q05O1es4j+LezEzqvadlnASTw15yoQpL2J
	 K/92+4B1qNluLLd1jnNxZsJQnQvMRdN8zvUG8DR3YtazASpkwayqyIxuoViCLkg2RrQ5W
	 V11Jx6KjzOdfrYkC5IS77d3LrJTj4SVNxCql4VFtw3Hd+q0Af79omhrxxjUrmWSKcXMyl
	 RhJ+IUd4tgXAUN+dOXr54KHK+PQn4GGY/t6eORZHF3Tc3ELCy0ELlhWTS69znGvtK9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QW1ITFc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682F4606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 18:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QW1ITFc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D230D1F0092B;
	Sun,  6 Dec 2026 18:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583283;
	bh=/Q9Bw5tWHopTeqL19gZdoutWpM768+kVdSTF0P/bkuo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QW1ITFc8yreWKjM0CLumSPvWKTOpRSGSlPxgy6IMILBBGKhUsBeJ7FMAp/MgqXKV7
	 SX88NvfshzIo887PEbvg5wp4dvyo9y9jDCoFO9kKuIAYF/AeME790FjGFfh/Q+6nMu
	 Dvjo4m/L4RK0tU+iQMRaU+3ui3QJLb+htMBN5ZJK6IJ3IAXY50x+bs8phzDsKW2fJI
	 L7oFSEoqDIZLgqrHfXPoZFgloBcbfQuqLrCKocHMSbsUu/HthOd0QBYBFIbO05lB8b
	 fNUI7kpwfDXXNZd7v5qWD26Nyj/SV5qOd9VVLMLvHIfGJvvP4QZLPcdge2A+tb/wzS
	 xi/noECYdwbvw==
Message-ID: <sashiko-outbox-252734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V2 0/2] net/mlx5: Expose SW RoCE monitor
 counter in vnic reporter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261206184509.892910-1-tariqt@nvidia.com>
References: <20261206184509.892910-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:54:43 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206184509.8929=
10-1-tariqt@nvidia.com
