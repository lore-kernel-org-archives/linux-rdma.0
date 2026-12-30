Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644287;
	b=ZeI5MIEy8FgQjvEOKR6jeb1C2LwkNfOmGaJ+dmG3KyRqmmlHrDKwCQevAAjtVQCjxKSv
	 2go6EDkkCZF56PmVVhFfCDcnBqUaktXa1Bl4ajV0ZsgAr3uLMNeVVIVNWTGWvjKMVNuaz
	 nyFg38dSdXeZQ/62LXFUxdl/PE077tOu6hkAoqMi0mO3RzqEKiVEmqxcGcymblZvmHByQ
	 CRUdJQwYglmbw/cYvkbwkwo3x2Fn7fpidk7xLn3+HeODcGNkyfU38uxiTt8pkcjY4cPjD
	 Zx8DytmAO8FDPRLI4mTyOJLVbwwzd1+Uj0ZNX8vbA21WjPYfNZuQCLi5AFAmti8ZrOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZEESar3MidsGcS0jDElNq8DVx9wn8yF54IhqSPFdamY=;
	b=bAjTvcTKE6xiRqzo7pHDEfXbDk/iivKrzJWDVTwooSmbpKD6eAcLBvs9CCZPlEFOfWqg
	 DUprbHuGA8NERKHeseGlK2a/HGdQeaaxaYY1fYNGe4qIrMDWET+BA5P5dqePYrPJ//Mrb
	 Gur8uM0GINpCdGhTfQlmhfHoopKcH6IirTPLIpbcCyGMEa9EyYr2BQMsT+Aq5euW/B3Hb
	 c3B1TJChLUTobNHZq3Nqz9qagpcMq4sbciVwnLZYDTwE3Y9FZXkvMjbSTxUpG6M+43f9b
	 boVS5KHm5+CnlFmmpOMozKfcVpyXyG313QubtXT1j6jg4KBmaGYxVUcotSvWxrll4Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N9/pW5Nn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FB0606A31F;
	Wed, 30 Dec 2026 15:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9/pW5Nn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A9341F000D9;
	Wed, 30 Dec 2026 15:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644287;
	bh=ZEESar3MidsGcS0jDElNq8DVx9wn8yF54IhqSPFdamY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=N9/pW5NneMrLYNbWx1XzTBdE/XEuzmZFjTCkqjUckWS4VFhHtx22JjmyPMswDlwqU
	 iOmsel3daYwQu/2U5t/at0TO/Dwl5E+IvS/sGYQ98X2zDLTcdqEtFo0F+Cc4BiZ2q0
	 /HsK4ANBzBZ7M8lKb05nnHdHmbfyp6Z7ELJdmSXrqXOd1S3yD50qtqYoXFpmqOgJhU
	 XhtgWWdxWhnI848SGFwTLNnPlqVJw/nxTxYI5HePRmytLRt5a6Ms+kOTAxXKhHK8e2
	 tCHN1rZj/8XF7WE+HCsE06hntkyd3kMchLP1TTvODiMpgLsJnl+OaRN4V5sUQHl1KB
	 hvZTvyUd1aP6A==
Date: Wed, 30 Dec 2026 07:24:45 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Gang Yan <gang.yan@linux.dev>
Cc: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, netdev@vger.kernel.org, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Alexei
 Starovoitov <ast@kernel.org>, Boris Pismenny <borisp@nvidia.com>,
 bpf@vger.kernel.org, Daniel Borkmann <daniel@iogearbox.net>, Dragos Tatulea
 <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, Jesper Dangaard
 Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Leon
 Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, Mark Bloch
 <mbloch@nvidia.com>, Nils Juenemann <nils.juenemann@gmail.com>, Nimrod Oren
 <noren@nvidia.com>, Saeed Mahameed <saeedm@mellanox.com>, Saeed Mahameed
 <saeedm@nvidia.com>, Stanislav Fomichev <sdf@fomichev.me>, Tariq Toukan
 <tariqt@mellanox.com>, William Tu <witu@nvidia.com>
Subject: Re: [PATCH net] net/mlx5e: kTLS, Prevent RX offload from using
 removed channels
Message-ID: <20261230072445.19a72fba@kernel.org>
In-Reply-To: <20261230032430.GA50203@yangang-pc>
References: <20261218060934.2262413-1-tariqt@nvidia.com>
	<20261226150808.3597bbc8@kernel.org>
	<20261230032430.GA50203@yangang-pc>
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

On Wed, 30 Dec 2026 11:24:30 +0800 Gang Yan wrote:
> Does this direction looks more acceptable?

Certainly looks like a much more obvious fix to the problem
you describe than blocking all configuration changes..
