Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326489;
	b=uPMUJDji1u45UGNTRQP/3VS9+pqY0gUUxKLgbyVMpMAS9k7eKm4GRX3IoNLKi0yhqksj
	 t0TGvO2BDeNvLZDCz333jcL8PXpc0JpfbqDTMmoN8jFSGORrA2H76tDqLngOaz2eXmhhQ
	 kEd469cjhVrxBR15u02/6QVfgaiPLBrRM5PmMNosx5BphPpBHaKIdrO9at6metMvmv84h
	 1Z1Odj3gY8JfGOsQ4tFDr+e/dhEN7gthY6wmJ04j7vofHBg48rbTrRZ2SPMHc6m4pkk/f
	 mDai1xyD+19zB0eGb5pNmfplrEexXAEYpJGJLy0nGe01gmNUH7Lol7AJ25UKBjsqIDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326489;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nVxsaWlxDrbJ63NTg9A07nQRPEJwNQTyebGj3ATo0OY=;
	b=M01dEQXQC+Zk2GvaaFqbAJt5/xG4NcGSPs3l/shcoYqONi6YcOK0a+Yfrxbh6VFM9JOv
	 SQUzmnJz4a2SPVC//2ICkxWj7YPgyOnKW1scxxuMx+rzj36rPK0FIaRrzdR+OqT83L1hQ
	 xFFTlb9u9jQvOfqRnw1GU+MmPTnf5HhrvHXiBT26TfCnBsGI7nXzA0/AZdYQ284Uozelg
	 2WQZoxZT2qhslqI0x8FkZKM2lHLunSXvybVPi42UN9GuW3Kc7CkQMplRocuGDmbPJnqSh
	 hFVyAh2eitAQ8fQsLEYG8Tc8uD4QzgnTsrO//YaxDgz4N8yaOWXZMeVckfN59C2BHpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcqJnryN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D682B606A31A;
	Sat, 26 Dec 2026 23:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcqJnryN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47451F000DA;
	Sat, 26 Dec 2026 23:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798326489;
	bh=nVxsaWlxDrbJ63NTg9A07nQRPEJwNQTyebGj3ATo0OY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jcqJnryN66uADx6ZdQqMDy8RH1izRAM+kFE4PoMeoR/0NRfFEKjDb3wWOC36/+VfP
	 +4CQbHJreBmEzHFlH6FdtW7rHBWyO8JLN+SMClZKtOY+jgill3vVPBnYSvK0FUtc1x
	 Dc+LiRULFI22YmC1wn5jU9MoKZqvepuhWVZeQrPmfKvX02qYGkPEWO6SUrpsq8gRG5
	 TQrTgj29D8r/O9BsnH4f+HJmezxt9xij+lJDqVPE80RIAOhqxUnX1GpwUAJn/GahII
	 MCydfJKocD/4qbzkpoz2TUXH5uXPfy//dDk5oTg5p46lMvW6qxewCm1tIxuZ9gOTZ7
	 B/xUrD8FeK+VA==
Date: Sat, 26 Dec 2026 15:08:08 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, Boris Pismenny
 <borisp@nvidia.com>, <bpf@vger.kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman
 <gal@nvidia.com>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend
 <john.fastabend@gmail.com>, Leon Romanovsky <leon@kernel.org>,
 <linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, Nils
 Juenemann <nils.juenemann@gmail.com>, Nimrod Oren <noren@nvidia.com>, Saeed
 Mahameed <saeedm@mellanox.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Tariq Toukan <tariqt@mellanox.com>,
 William Tu <witu@nvidia.com>
Subject: Re: [PATCH net] net/mlx5e: kTLS, Prevent RX offload from using
 removed channels
Message-ID: <20261226150808.3597bbc8@kernel.org>
In-Reply-To: <20261218060934.2262413-1-tariqt@nvidia.com>
References: <20261218060934.2262413-1-tariqt@nvidia.com>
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

On Fri, 18 Dec 2026 08:09:34 +0200 Tariq Toukan wrote:
> mlx5e_ktls_add_rx() takes the RX queue of the socket from
> sk_rx_queue_get(), and uses it to index priv->channels.c[] and to set
> up the TIR of the offload. The resync paths later index
> priv->channels.c[] with the same stored queue. The queue is never
> checked against the current number of channels:

This fix looks highly unusual, could you spare a paragraph and explain
what the internal/device requirements are? I'm guessing the device
requires us to use the channel on which the packets are flowing?
This should be moot after a restart?
Are you also blocking RSS indir table changes?

Other than that sashiko's last comment seems legit.
-- 
pw-bot: cr
