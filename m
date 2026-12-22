Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982325;
	b=GPnpK2GVjFY13h5hHQl0fAXyrBlntlgyFLL/9FngpYaZE2nI8mCWx3YqrrJ5ufmkSA6B
	 IbkDnsuFcuO6h89/HkX2UTbwYiQtmhidHCcveodLaSPkc8CpKSkLosoeZa6hGbmpX2er+
	 1R8gworiCFPQT7lhx69BPcHx2m4Gi+b51+kywuaCfCt7jodP2aW4GYc23zyMi1MDoPAfc
	 5NPl8rqSebTR5re/lhBP09FtMNzKfyN/t/2cOI7ozSzav0nbZv/IKIUBxfJhQ+CpqNXlw
	 CC3e4KVzP4jaYWPr4pUz6glDwgObdtX6DzbIhgW1qS3DqVyzARIpAzstqqiBUenJRgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982325;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N0wEdisnIazVgUqMQ9EZ6w2/Y29cVFOiglVja4TrSu0=;
	b=1fbDPgdphyLegPj2ssIIkKCHGWbpUX3IGJTqULZB4voOF9omxcKhJBwK0UObZpHfYJIp
	 WcgE5eyoJTrXifyHRXMwhjy+f2mOWneVUyGf554OgOHTJ90UUPLWjmlWBQNybVlSeCIUR
	 a1QgR5GoBW9YJKJ8mV1sYP/17jN5qzkEQmsUM6TM9dpp3FnKc/6IAGZSx71vnwvHBbUDJ
	 +vLFj4CEU5XGAdt4v61LWtypYisCeYmNGs/AP4x+Vzbzj4g4D5PrOZxyOZDBNlqCbLUCG
	 MCJwOq68gVcinDMp8A8Nelo95HgmTanQVmFaAaXzY4AS7QKYFwuRsEIQ5TXSRhtPRDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z13PKewj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2948F606A680;
	Tue, 22 Dec 2026 23:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z13PKewj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43FD41F000D9;
	Tue, 22 Dec 2026 23:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982324;
	bh=N0wEdisnIazVgUqMQ9EZ6w2/Y29cVFOiglVja4TrSu0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Z13PKewjHvAu24R7QxcwzPfnv0zI7pD9k4gHTrlz7QT+0M4efy9Hjv4yLjIpqPGv6
	 lxd214MBnDe9QODns01KwnnKuoNWcb2+H1Z5ORtOeuNj7EBvnC0LPZEY/Ae4owokwI
	 9irLOEIpvUEHS8zCH43TbLhV1QrL2TKZKbQMl+lPGHuN75F2BbhrTWefJWDREjwfvE
	 wpOzLu8598f0GWZeI9QM2/ZB+wulFrGDrbPCndH388LGHvn5gSmFqjH4b9EaYKToIi
	 qd4SjX85TrWbjde4naNFWiqMoCJkAuZ/H7l38nskas/YqAlFohi8B7R1wsXvrDlbrj
	 /+pJ3qjJQmXrA==
Date: Tue, 22 Dec 2026 15:32:03 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Eren <manbing3@gmail.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, linux-rdma@vger.kernel.org, Jason Gunthorpe
 <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, Jay Vosburgh
 <jv@jvosburgh.net>, syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Subject: Re: [PATCH net v2] net: annotate data-races around dev->flags
Message-ID: <20261222153203.49328e7f@kernel.org>
In-Reply-To: <20261216232740.1787637-1-manbing3@gmail.com>
References: <20261216232740.1787637-1-manbing3@gmail.com>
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

On Thu, 17 Dec 2026 07:27:40 +0800 Eren wrote:
> From: Eren <manbing3@gmail.com>

You show up in patchwork as Eren Chou but the patch is authored by just
"Eren". Please repost with the full name.
-- 
pw-bot: cr
