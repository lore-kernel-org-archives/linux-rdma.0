Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622885;
	b=R+0OLonOFND8OOX3nvrmzW9NvkcxQ/c9Ty6zhKhNYTMMcF9MQ07pYOpDVcZM2G52oYlE
	 jrmkDwbQGzzAGakXmR1+jKZU2EavNzvuqkpBFz4lRnH+gwmmH7gko6WeEDgSSQZ+8W8oV
	 87KRAf5qUwgQsirBZDbU65pwmyMtGgeN0OsclzItHrA+JBEei+CSI0PeeBxoA8vHDjEVz
	 XWdmCLNvkppEw8jm2N22Y0Jvjs34dLavqL8Ik1YzmNRUcxgLNnWGvWqgF7JwlPZqGrWC+
	 xrNQusVqmdsJaHa+wZYp0lmY7H5WZnOSorRs/SPqm0VBjyZzSqiAfL7JLYxO0bet/jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622885;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5tPrl5Kka6I1/0Bo8ACVbMHuwLLZIbngZgoVYL5byFk=;
	b=3p5cjL/IR/5XCABQi3KslrixvcnUBbHziyRmV5LbNI72qgobVJIEuv7i9W0T7MWLvxoy
	 /MuoqSaXbDBya2hVzUpVVaIMwHc5wIx0dpsXDWadBodHPzJY4c8v/lzIJfog41f0uePaa
	 oUsOpj3SL3Gf6AUVRt19YIpOgr5PaDBceIxowxXRcUdtQsxVqELvHj0qtnBGtKOZZugue
	 5d9CyuM3gShVLRq7Gzl0TXubCSKCbGZ0SEExiU1cs82DnruTUsdOMZBZooUXKw7fd6vYj
	 NRLc+StsQMpwzrx3CgW6BXEfZ7FYeRksnPOPMrptWPGVxZyiZucMBMndJPfsU1XA5Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxcsVBjE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85BB606A32D;
	Fri, 18 Dec 2026 19:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxcsVBjE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48E1B1F000D9;
	Fri, 18 Dec 2026 19:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622885;
	bh=5tPrl5Kka6I1/0Bo8ACVbMHuwLLZIbngZgoVYL5byFk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WxcsVBjESEgmVW3x3dX5KwixCUmbCNebjp62mEhrPAweXBrJwloO6RAy/wqQ5cLu0
	 A0S1NRnj0h1RIl9q1WC78tScYQOcF6UwZE9/PRNiYLz6ja+YDtxSfuYHJzypyoTvcp
	 RM24rmuj1Y4yLO7W8CWJyum8LyUkpAAD77GphSst1CV1dbEybHsN1AIP7V3FjC+SpJ
	 xoHdgD5UQOMw5vRULy+Iuuh1toKFpMwMeE073delyMzzKv2nz8QLuCX3rjLXeEr07w
	 BXskXxWy2A2BbdbXWn8HVxCQZm3zJJ9M9pcE/1dkMpRjABwR/EkFvog+RAIoU2pZAC
	 qArTkXlgaqT9A==
Message-ID: <sashiko-outbox-278552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 01/83] net/smc: don't look at the buffers of a
 connection that was freed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-1-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-1-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:41:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net/smc: spin_lock_bh() under non-BH hash read_lock in
  __smc_diag_dump()
--

commit 951ecbb5bcf684fdcfa58d6ede4a68d4c42f7383
Author: Christian Brauner <brauner@kernel.org>

net/smc: don't look at the buffers of a connection that was freed

This commit sets conn->freed under sk->sk_lock.slock in smc_conn_free()
before releasing connection buffers, and checks conn->freed under the same
spinlock in smc_cdc_msg_recv() and __smc_diag_dump().

> diff --git a/net/smc/smc_diag.c b/net/smc/smc_diag.c
> index 15485a08d9a05..8203cde0dba11 100644
> --- a/net/smc/smc_diag.c
> +++ b/net/smc/smc_diag.c

[ ... ]

> @@ -143,6 +140,16 @@ static int __smc_diag_dump(struct sock *sk, struct s=
k_buff *skb,
>  			.tx_fin.count =3D conn->tx_curs_fin.count,
>  		};
> =20
> +		/* smc_conn_free() gives the buffers back or frees them */
> +		spin_lock_bh(&sk->sk_lock.slock);
> +		if (!conn->freed) {
> +			if (conn->sndbuf_desc)
> +				cinfo.sndbuf_size =3D conn->sndbuf_desc->len;
> +			if (conn->rmb_desc)
> +				cinfo.rmbe_size =3D conn->rmb_desc->len;
> +		}
> +		spin_unlock_bh(&sk->sk_lock.slock);
> +
>  		if (nla_put(skb, SMC_DIAG_CONNINFO, sizeof(cinfo), &cinfo) < 0)
>  			goto errout;
>  	}
> @@ -181,7 +188,10 @@ static int __smc_diag_dump(struct sock *sk, struct s=
k_buff *skb,
>  		copy_to_smcdgid(&smcd_gid, &smcd->dibs->gid);
>  		dinfo.my_gid =3D smcd_gid.gid;
>  		dinfo.my_gid_ext =3D smcd_gid.gid_ext;
> -		dinfo.token =3D conn->rmb_desc->token;
> +		spin_lock_bh(&sk->sk_lock.slock);
> +		if (!conn->freed)
> +			dinfo.token =3D conn->rmb_desc->token;
> +		spin_unlock_bh(&sk->sk_lock.slock);
>  		dinfo.peer_token =3D conn->peer_token;
> =20
>  		if (nla_put(skb, SMC_DIAG_DMBINFO, sizeof(dinfo), &dinfo) < 0)

[Severity: High]
Can calling spin_lock_bh(&sk->sk_lock.slock) inside __smc_diag_dump()
deadlock on CONFIG_PREEMPT_RT and run softirqs under the global hash read
lock on non-RT kernels?

smc_diag_dump_proto() holds read_lock(&prot->h.smc_hash->lock) without
disabling bottom halves, while smc_hash_sk() and smc_unhash_sk() take
write_lock_bh(&h->lock).  On CONFIG_PREEMPT_RT, this inverts the lock order
between h->lock and per-CPU softirq_ctrl.lock:

smc_diag_dump_proto()
  read_lock(&h->lock)
  <preempted on same CPU>
    smc_unhash_sk()
      write_lock_bh(&h->lock)
        local_lock(&softirq_ctrl.lock)
        rt_write_lock(&h->lock)        <-- blocks on reader
  <resumed>
  __smc_diag_dump()
    spin_lock_bh(&sk->sk_lock.slock)
      local_lock(&softirq_ctrl.lock)   <-- deadlock

Any unprivileged local user can trigger this via NETLINK_SOCK_DIAG when
active non-fallback SMC connections exist.

On non-RT kernels, each spin_unlock_bh() drops the softirq count to zero
and runs do_softirq() inline while read_lock(&prot->h.smc_hash->lock) is
still held, stalling concurrent hash writers across the socket dump.
Locking sk->sk_lock.slock twice per SMC-D socket also adds unnecessary
contention with smc_cdc_msg_recv().

Note that commit d7900fa51642 ("net/smc: fix lgr/lnk lifetime vs diag
reader race") already unhashes sockets before smc_conn_free() on mainline.
If sk->sk_lock.slock is still needed here (for example for stable
backports), smc_diag_dump_proto() should use read_lock_bh() /
read_unlock_bh() and __smc_diag_dump() should use a single bh_lock_sock() /
bh_unlock_sock() section per socket.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D1
