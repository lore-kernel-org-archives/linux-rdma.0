Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622674;
	b=v2jn5Ljonf2cWObYEaubsu5Dob5AVQ6akCeKcMrEcNsb6nz5AlNHPP8Vqe8xLZRPT5pt
	 c+U10WGuwTIZ8QP+HiphOsj7OQKbnBUSNY5OllbF4uKNytwEbnBjjhtSIGEt7i34y86ZL
	 uuTig3OiL1Y2oSUsOHW18UPX03XkGb10x6LpKZ1IISBjPF4uHpMrpoJKp73GZz4mXc6nQ
	 WbHLE975q1mwrhy0cZdaw/09qsRaAVYi+3YK8oJhQoPzYqKiNLWwb/KxwJDprle/t47Rp
	 NwfvmBAbWtvmmvQtvhEgzKrUMjBzzIm/DupHE1OHmzIyACckPQNVD/IagHQ/w7BcVEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rilPBl4JfSy+pGtTAKNXb4z3Qe/DUOEu2fH5mKdFggA=;
	b=M2PhHzdZBhQrTBiumpmKsp4WmBAKrPbrh4ZjWhCtfXOOi8FF1F1in5ce7qSD1dYpk8/z
	 S0L0XRetlupWw0pC/zMYbGddLnk+LI5McwDHnb7dI+Zfs8s1OhaXu3h1jnQh6Uo5J6bZL
	 aYe7eodPXAWEo52N4RpTOWLaA+ckeMarBgSLeFd9SXFKs94gG/ZMxCDnkMPvELoOMtju5
	 KXYNycHTg6MmzoOenk7jD8Nk173VFFfqV7EA5SELcxr0XazVqFY3wrg5B7EmbKCNGfTdc
	 CfwDZLle0bBgU/xU743hs5dd46tYVuD5bRTiv+DzBxbeYAwAUumKY/OTuRkS0whpIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK9sZrPp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C101B606A331;
	Fri, 18 Dec 2026 19:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK9sZrPp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EFDD1F000D9;
	Fri, 18 Dec 2026 19:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622674;
	bh=rilPBl4JfSy+pGtTAKNXb4z3Qe/DUOEu2fH5mKdFggA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DK9sZrPps9cesUDqNYgQwrEniPWBKSA6KT9CuGxT86RYDafxcWpG5wimJxkNhw96Q
	 XNGG+xoRzZUjyVMhq0DV6Kj+zLpg8TSpXZDdL9tl/LmMWpdrkiCz4+w7kT9bTL+ysz
	 fb2msPRPblkBOyrflfVu7HDB2KolWnxPVMVfbIsAP3kZ+nxxd3ubqh/RoIB3vilAQ/
	 Zh2bBCx9sBHc0D6JpHxAUqHdLTGyPnQsd1fU5/hg4za8CM47AH5ZGja9JsAKdm17Qo
	 8/g3F4luQ67yTcN74jCh2MYoPU74m6U3tZ9ZArJCVQH7MQhgJUVtI4ViKaZJ3wMAut
	 8YyJYh5sQfTGA==
Message-ID: <sashiko-outbox-278538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 04/83] net/smc: account for the first chunk if the
 second fails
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-4-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-4-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:37:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/smc: smc_rx_recvmsg() retries memcpy_to_msg() on advanced
  msg_iter
--

commit 13f7340526ac9fee68f34205546ceffbab63e21e
Author: Christian Brauner <brauner@kernel.org>

net/smc: account for the first chunk if the second fails

When smc_rx_recvmsg() fails on the second chunk of wrapped receive-buffer
data, this commit reduces copylen by the failed chunk and breaks out of the
inner loop so bytes_to_rcv and the consumer cursor account for the first
chunk.

> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> index 4fc91a42f9730..55cb224b9058b 100644
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c
> @@ -527,6 +527,14 @@ int smc_rx_recvmsg(struct smc_sock *smc, struct msgh=
dr *msg,
>  							smc);
>  				}
>  				if (rc < 0) {
> +					if (chunk) {
> +						/*
> +						 * read_done counts the first
> +						 * chunk so consume it
> +						 */
> +						copylen -=3D chunk_len;
> +						break;
> +					}
>  					if (!read_done)
>  						read_done =3D -EFAULT;
>  					goto out;

[Severity: Medium]
Can breaking out of only the inner loop retry memcpy_to_msg() with an
already-advanced msg->msg_iter?

When read_done < target (for example under MSG_WAITALL or SO_RCVLOWAT larger
than the first chunk), the outer do-while loop continues after updating
bytes_to_rcv and local_tx_ctrl.cons, and re-runs memcpy_to_msg() for the
second chunk starting from offset 0.

memcpy_to_msg() calls copy_to_iter(), which advances msg->msg_iter by any
partial bytes copied before faulting without rewinding it on -EFAULT, while
read_done, read_remaining, and the consumer cursor stay behind.

If the faulting page becomes writable before the retry, those partial bytes
are duplicated into the user buffer, shifting subsequent stream data and
desynchronizing read_remaining from msg->msg_iter.count.  Even on a
permanent fault, the retry re-runs smc_rmb_sync_sg_for_cpu() and faults aga=
in.

Exiting to out after updating bytes_to_rcv, the consumer cursor, and the
tracepoint when rc < 0 would avoid reusing the advanced iterator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D4
