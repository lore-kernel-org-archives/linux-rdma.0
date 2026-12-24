Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146324;
	b=r7smiZKDFKyNm7r6B+UgWBS8YGPXYmJ9Cts44+SVqH/+vTiO59nJ9zSxSmryjnGGn+Fk
	 sxnXwWhRKjH2CehzAosyV15r/khcuiwA/lXXHhyBB8EDLI1iUB5i30sha2PNcm0cQV8cd
	 P35EFDul8ztdNby8JfGkrtz0KxIoBGmLtP0aHLpxG0ul1Gdxqsjb0zeOascerGBzWgdx3
	 eWZQJNklAy9jPqB6LcbaVX+cpL1UA0iLGvcWpjR1xnk8OzjMzR5WZd6Q3fLxZqSNg21Cl
	 CrJrXBEnavKQ11KzyxrCjtQUC0wTR1kIr2KpSoCW68JB/Hnv5XfGC5OkfzLJUCg9JMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8xunm+sxMIrmwG6EP+GXM3Z4QxtlrA1KqeTCqD3JE4I=;
	b=sbRq35r0bllrCvbWs94FJ4qutlvK4+Gk2gJ4cOiE26W8GyqZMLulsVEY/iZ2bXn4OPn2
	 PffF4rkkaT/vyp9b6uTNFpZENDNszxdLxKKhK7Iwq6YNFiGRi7u4HuiZxHiZwavI2a0KT
	 mQHHT21NzTvDlDvq02CS1tvqaiRYOO77RzC2Ewamejp1yIIaIgfrEUjzc06WDgZjI9Qzl
	 yi9DxprzKlEZEtSa6XZD979sgskeWEmz5ptssToeXMpJR6w8dTsGDtkxmbeKhGCYbGaD0
	 vcZ/CMa+BKANUEB59p/v9zzSNjQfVOXuT9bfmhY22FtUtNCPeSfKczQq6kBNYKCHWig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4uBVjjg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25813606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 21:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4uBVjjg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D10E01F000DA;
	Thu, 24 Dec 2026 21:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798146323;
	bh=8xunm+sxMIrmwG6EP+GXM3Z4QxtlrA1KqeTCqD3JE4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n4uBVjjg3ZbnswZK0dAMAc8efBzp1OI+lJl8Ak0WfIFUIKyhqBIr9FKuHt2C1j1IM
	 Sezp71vMgjj1BqaMSeMJZ1el+cmdW5/7QvlX1RJKL4as7CU9zdwpA6mt1J7vcig0Md
	 98gQJDAn9zxQg+aAkxXQzH7xokJwD0bl84sxu3/iHeDVbVRW7Gh9ozRr2K2tsVQLsK
	 1a9QY63uonzYAIEUKgFiqJAqKwgYfmwSs7I3I1h2X8pSYsxxJWy6S31xTxHqiEhG1k
	 n+auxalrm7x8brCiwu5axtGC2eVLUAlG6ByDNZWZsJqiPELRhj3cZnomhBugifQqbD
	 5FcrGsFZZjLlA==
Message-ID: <sashiko-outbox-287688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] IB/mad: Wait for agent_send_response() before freeing
 the agents
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261224205426.1878905-1-omermetekaya0@gmail.com>
References: <20261224205426.1878905-1-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 21:05:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] IB/mad: ib_agent_port_close() accesses internal cq->work and
  double-flushes
--

commit a2ef90693c2414fef963d9fee8d8436b22c2a12d
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

IB/mad: Wait for agent_send_response() before freeing the agents

This patch flushes the receive CQ work items for a port's MAD agents in
ib_agent_port_close() after removing the port from ib_agent_port_list and
before unregistering the agents.

> diff --git a/drivers/infiniband/core/agent.c b/drivers/infiniband/core/ag=
ent.c
> index 7847ede210bf8..7a5fe4b61c7fc 100644
> --- a/drivers/infiniband/core/agent.c
> +++ b/drivers/infiniband/core/agent.c
> @@ -222,6 +222,11 @@ int ib_agent_port_close(struct ib_device *device, in=
t port_num)
>  	list_del(&port_priv->port_list);
>  	spin_unlock_irqrestore(&ib_agent_port_list_lock, flags);
> =20
> +	if (port_priv->agent[1])
> +		flush_work(&port_priv->agent[1]->qp->recv_cq->work);
> +	if (port_priv->agent[0])
> +		flush_work(&port_priv->agent[0]->qp->recv_cq->work);

[Severity: Low]
Should ib_agent_port_close() reach directly into recv_cq->work without
checking cq->poll_ctx or using a CQ helper?

In struct ib_cq, work shares a union with struct irq_poll iop and is only
valid for workqueue poll contexts.  If mad.c ever switches its CQ away
from IB_POLL_UNBOUND_WORKQUEUE, flush_work() would corrupt iop or touch
uninitialized memory.

Also, create_mad_qp() assigns the same port_priv->cq to both QP0 and QP1,
so when both agents exist this flushes the same work_struct twice.

Keeping agent lifetime synchronization in agent.c (for example with a
refcount and completion on struct ib_agent_port_private), or adding a CQ
helper in drivers/infiniband/core/cq.c that checks cq->poll_ctx, would
avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224205426.1878=
905-1-omermetekaya0@gmail.com?part=3D1
