Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874349;
	b=kpFvRxYjZbH4Ic54CBhWTQQ92tnDibYhlXgKL6yXWbzk8fYY4Ferv7lnitgfhvs0AqtZ
	 kRn8Yy8V2Cu9/qzxqAcQG9Ntk6GTUH0Du1PMlHEjFlTz7T1u9Iuic4WO6xngYiOZkHQ13
	 bJGMSe2nTEupelyg1y4xbeP2a9zko7EFn4w0vx+xwR+JtVl7TY82Q63E5pApSjfS4XEUT
	 i9MIyztR9+8T3KMxog6lIVpsKzQGAzK5LxrLRLxX7vvAcMk/1lDUdbJtC/pvT6v4nKKPo
	 BDMIh+MPIcrX23WOexml0/epXQ7xkJtd7zNd5O59WqULjLIVjk+7HpxJ7mqJz+yd35Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CZ1GxMQ/voure6TaJfulTqxrdk7+UceNZUuVR6EYIXY=;
	b=iCyYFtivIIKytMkniwKXDD3dFG6VIaiE1WQ8TwxeO6fF49Vj4DOZz5kF72EsTPHXNP2R
	 G+xpXUXzSL7OAh7lzyXBtRrRG05/5FLdiWCEZKIk+CuM+FyIxhZsiLwJGXM+JatFnmPuo
	 utyLzrX3iI+m5OqochCjg4FSsM3R6lpVkktnMw70EUYnoiDwTW0UQXg6zydp27b2sciax
	 wPiArFG0falRGjwpPuiw+LH3w0Y9o2LFoG0/4AbSi5LLa8qbKI6JU4CiR8Iz5lB4IGtMd
	 iLl0vAL98L01Xgh2O+UfrUHopLU527Lpt7x3SJKf1ymwsX3vtuLqQJt3BeHv68HaJ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kanfFa4P;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE60606A67A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 17:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE60606A67A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kanfFa4P
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f56acfa9beso175215ad.0
        for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 09:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797874349; x=1798479149; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZ1GxMQ/voure6TaJfulTqxrdk7+UceNZUuVR6EYIXY=;
        b=kanfFa4PmMojJDpwjhig5RLOFpjiU+8Ki4Gc8ZmDG4qnicaqS7A/JUDfQYhrspVUEU
         i4NEVT3LrjSSS++Gn1gHt/v5TlX+78U46rKK1rWrMA4q9tN/RUPQT1J+DIR0kiHlLzHE
         MCZ/J0YMeGkes4zeIw0LXo9PcsPEdCJy+aqvmlGmyQgPURoBfwmir4yAyVkUXxVvsnV8
         zfZEWdsPbEw1Eo1uNylOZ64wkI32EM/SvkK7CK4m6a+yFvqXyrv/AdljvOOc6IeeyZ4k
         SznjBmxf4clq2iF4qOFr3rAZdwPIg7Qy0HLrY7h+9QwTs/dVLbxbkEztw3YctvchW5vO
         dE2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874349; x=1798479149;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CZ1GxMQ/voure6TaJfulTqxrdk7+UceNZUuVR6EYIXY=;
        b=AOXniLEsW1djhNbg4LsXWlNuZetJCygW4QclZG9FIJwsYjjb7nLrcZ9rk3KbkbkV0n
         eaOhWxm7CyXPqlgudN2Cm0ZMqlOSAOTurOR+GV/fC+AwlFJ3eS78bwy31YUXKjPjhzc6
         prqxg2ODF7DnKuEGx7JltQsODwrsI863uNV2ukvOSWb6NeahXv/F9e3ImO9HhspGVk6u
         2GxsDv1SMXf0s40We5qLPbNuyIOZSWvHIub4EcbSXp++PzfS7Iku/ZiEcOTj1BcM0bbA
         o3gVyeWPIIHqidDxLEddImbTjAJjLe3L4JgGjw514vNytcyCYgdym1cn2NT32A/R7FSY
         yXLA==
X-Forwarded-Encrypted: i=1; AL+hErHT/L+maEuc+xF2hR0vEvLL43Pn/WpEKhzVef0ipkKpPFzhALJ14iwFbKqT2SvRRkg/OUNecrxflKj6@vger.kernel.org
X-Gm-Message-State: AB4q+uExa+SOhNNdqLUbDofWTAsU8uOaLHA9V64XcagVc8HY4ErP3Lna
	mkZJE0IwtsoO1CoE4z1wzFc4CuoCxA3gQil56UjWvgwM4gT8yR3dQXMIA1Nx6GPZ/Gs=
X-Gm-Gg: AZFdTZdk+pno0o7oWwc6dpVE3jg5FWkz4VsJhvp4Xa4E/9IlsN4HRlGs/AtUt+N39TU
	Imr4opzVGeebjykzzFiIZX3AOU4iB7YyVqmqag2MXx0fJTze5uKSZzxOekmwbFyZMN3LpOFklKH
	Ekbxi2gHwE1FAMzS57W3wCZd2W0lsrtmWqLFZy3JDO4UYoU/IqIoWoqrhBTBfAh9Z+IRDcLOdJZ
	CgYWXs2J183t2vwTBTzkf/U8y/HaYYkI9IjM/YIgynlDyORjK8g13LfUiGXDnGzQDClTI0zWS10
	2EevrwkRWmWc88p3vksopwt1Yns2a5+YenIxlD2Qn7miJiWOxF2ZZJVmeNJx2KI5HuUmn07QGKI
	ognu2A6tyNfcIBSI7Vn2jayrEZBj46DpHaLwfSpdiGiGB7l5TU55JY5L72Yv3s4squDuwYkEnyD
	guGCdpSZLOYYwNt/fDqiEp8N16amB/WdNYq1kJ19U7pGLf9hLhh+UYH/pIN6D+1iY8cOOgdcLYF
	exuLEpzmfNVYXDigXDgNKnHUsUJ+abkE9ZtT3NiuMXpJDvRpz2xO1Aem7FQiJzFwuWNW+nrDJao
	lL5NfAWiS9OuSPXjIkBNXNEPg1aYN7WwseXD0/SfzJqR7f0GPNHr2L54b6BVs1Gh
X-Received: by 2002:a17:903:4586:b0:2f5:3da8:ddc3 with SMTP id d9443c01a7336-2f58cb3c4cemr60867395ad.3.1797874348688;
        Mon, 21 Dec 2026 09:32:28 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:42::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm36474995ad.58.2026.12.21.09.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:32:26 -0800 (PST)
Date: Mon, 21 Dec 2026 09:32:24 -0800
From: Joe Damato <joe@dama.to>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	bpf@vger.kernel.org, Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	Mark Bloch <mbloch@nvidia.com>, Nimrod Oren <noren@nvidia.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Subject: Re: [PATCH net] net/mlx5e: XSK, Set the pool RXQ info when the RQ is
 activated
Message-ID: <ayliqIKQuP5yww4+@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Tariq Toukan <tariqt@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	bpf@vger.kernel.org, Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	Mark Bloch <mbloch@nvidia.com>, Nimrod Oren <noren@nvidia.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>
References: <20261221100252.3190641-1-tariqt@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221100252.3190641-1-tariqt@nvidia.com>

On Mon, Dec 21, 2026 at 12:02:52PM +0200, Tariq Toukan wrote:
> The XSK RQ points the buffers of its pool to its xdp_rxq_info when it
> is created. On a channels switch, the new channels are created while
> the old ones still run, so the pool is pointed to the new RQ while the
> old RQ still receives on it. If the switch then fails, the new
> channels are closed and freed, and the old RQ goes on receiving into
> buffers whose rxq points to freed memory.
> 
> Point the pool to the RQ when the RQ is activated instead. A new RQ is
> activated only after the old one stopped receiving, and is never
> activated if the switch fails.
> 
> Found by an AI-assisted code review (Claude) of commit ff1ee9cc8993
> ("net/mlx5e: Fix XSK pool corruption when switching channels").
> 
> The use-after-free was reproduced on ConnectX-7 by making a channels
> switch fail in a test build, with an AF_XDP socket receiving traffic,
> and this patch was verified to fix it.
> 
> Fixes: 39d6443c8daf ("mlx5, xsk: Migrate to new MEM_TYPE_XSK_BUFF_POOL")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
> Reviewed-by: Nimrod Oren <noren@nvidia.com>
> ---
>  drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c | 2 ++
>  drivers/net/ethernet/mellanox/mlx5/core/en_main.c      | 1 -
>  2 files changed, 2 insertions(+), 1 deletion(-)

Reviewed-by: Joe Damato <joe@dama.to>
